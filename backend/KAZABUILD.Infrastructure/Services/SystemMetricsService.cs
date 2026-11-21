using System.Diagnostics;
using System.Net.NetworkInformation;
using Microsoft.Extensions.Hosting;
using Prometheus;

namespace KAZABUILD.Infrastructure.Services
{
    /// <summary>
    /// Background service that periodically updates system metrics (CPU, Memory, Network).
    /// </summary>
    public class SystemMetricsService : BackgroundService
    {
        private static readonly Gauge CpuUsagePercent = Metrics
            .CreateGauge(
                "system_cpu_usage_percent",
                "Current CPU usage percentage (0-100)");

        private static readonly Gauge MemoryUsageBytes = Metrics
            .CreateGauge(
                "system_memory_usage_bytes",
                "Current memory usage in bytes");

        private static readonly Gauge MemoryUsagePercent = Metrics
            .CreateGauge(
                "system_memory_usage_percent",
                "Current memory usage percentage (0-100)");

        private static readonly Gauge MemoryAvailableBytes = Metrics
            .CreateGauge(
                "system_memory_available_bytes",
                "Available memory in bytes");

        private static readonly Counter NetworkBytesReceived = Metrics
            .CreateCounter(
                "system_network_bytes_received_total",
                "Total number of bytes received over the network");

        private static readonly Counter NetworkBytesSent = Metrics
            .CreateCounter(
                "system_network_bytes_sent_total",
                "Total number of bytes sent over the network");

        private static readonly Gauge NetworkBytesReceivedRate = Metrics
            .CreateGauge(
                "system_network_bytes_received_per_second",
                "Network bytes received per second");

        private static readonly Gauge NetworkBytesSentRate = Metrics
            .CreateGauge(
                "system_network_bytes_sent_per_second",
                "Network bytes sent per second");

        private readonly TimeSpan _updateInterval = TimeSpan.FromSeconds(5);
        private Process? _currentProcess;
        private DateTime _lastCpuUpdate;
        private TimeSpan _lastCpuTime;
        private long _lastNetworkBytesReceived;
        private long _lastNetworkBytesSent;
        private DateTime _lastNetworkUpdate;

        protected override async Task ExecuteAsync(CancellationToken stoppingToken)
        {
            try
            {
                _currentProcess = Process.GetCurrentProcess();
                _currentProcess.Refresh();
                _lastCpuUpdate = DateTime.UtcNow;
                _lastCpuTime = _currentProcess.TotalProcessorTime;
                _lastNetworkUpdate = DateTime.UtcNow;
                (_lastNetworkBytesReceived, _lastNetworkBytesSent) = GetTotalNetworkBytes();

                while (!stoppingToken.IsCancellationRequested)
                {
                    UpdateMetrics();
                    await Task.Delay(_updateInterval, stoppingToken);
                }
            }
            catch (OperationCanceledException)
            {
                // Normal service shutdown
            }
            catch (Exception ex)
            {
                // Log error but don't crash the service
                Console.WriteLine($"Error in SystemMetricsService: {ex.Message}");
            }
        }

        private void UpdateMetrics()
        {
            try
            {
                _currentProcess?.Refresh();

                // Update CPU metrics
                UpdateCpuMetrics();

                // Update Memory metrics
                UpdateMemoryMetrics();

                // Update Network metrics
                UpdateNetworkMetrics();
            }
            catch (Exception ex)
            {
                Console.WriteLine($"Error updating metrics: {ex.Message}");
            }
        }

        private void UpdateCpuMetrics()
        {
            try
            {
                if (_currentProcess != null)
                {
                    var now = DateTime.UtcNow;
                    var currentCpuTime = _currentProcess.TotalProcessorTime;

                    // Calculate CPU usage percentage based on process time delta
                    var timeDelta = (now - _lastCpuUpdate).TotalMilliseconds;
                    if (timeDelta > 0)
                    {
                        var cpuTimeDelta = (currentCpuTime - _lastCpuTime).TotalMilliseconds;
                        var cpuPercent = Math.Min(100.0 * Environment.ProcessorCount, (cpuTimeDelta / timeDelta) * 100.0);
                        CpuUsagePercent.Set(cpuPercent);
                    }

                    _lastCpuUpdate = now;
                    _lastCpuTime = currentCpuTime;
                }
            }
            catch
            {
                CpuUsagePercent.Set(0);
            }
        }

        private void UpdateMemoryMetrics()
        {
            try
            {
                if (_currentProcess != null)
                {
                    // Process memory usage
                    var workingSet = _currentProcess.WorkingSet64;
                    MemoryUsageBytes.Set(workingSet);

                    // Try to get system-wide memory info (works on Linux, may not work on Windows)
                    try
                    {
                        var memoryInfo = GetSystemMemoryInfo();

                        if (memoryInfo.TotalBytes > 0)
                        {
                            var memoryPercent = (double)memoryInfo.UsedBytes / memoryInfo.TotalBytes * 100.0;
                            MemoryUsagePercent.Set(memoryPercent);
                            MemoryAvailableBytes.Set(memoryInfo.AvailableBytes);
                        }
                    }
                    catch
                    {
                        // Fallback if system memory info cannot be read
                    }
                }
            }
            catch
            {
                MemoryUsageBytes.Set(0);
            }
        }

        private void UpdateNetworkMetrics()
        {
            try
            {
                var now = DateTime.UtcNow;
                var (currentBytesReceived, currentBytesSent) = GetTotalNetworkBytes();

                // Calculate bytes since last update
                var bytesReceivedDelta = currentBytesReceived - _lastNetworkBytesReceived;
                var bytesSentDelta = currentBytesSent - _lastNetworkBytesSent;
                var timeDelta = (now - _lastNetworkUpdate).TotalSeconds;

                if (timeDelta > 0)
                {
                    if (bytesReceivedDelta > 0)
                        NetworkBytesReceived.Inc(bytesReceivedDelta);
                    if (bytesSentDelta > 0)
                        NetworkBytesSent.Inc(bytesSentDelta);

                    var receivedRate = Math.Max(0, bytesReceivedDelta / timeDelta);
                    var sentRate = Math.Max(0, bytesSentDelta / timeDelta);

                    NetworkBytesReceivedRate.Set(receivedRate);
                    NetworkBytesSentRate.Set(sentRate);
                }

                _lastNetworkBytesReceived = currentBytesReceived;
                _lastNetworkBytesSent = currentBytesSent;
                _lastNetworkUpdate = now;
            }
            catch
            {
                NetworkBytesReceivedRate.Set(0);
                NetworkBytesSentRate.Set(0);
            }
        }

        private (long BytesReceived, long BytesSent) GetTotalNetworkBytes()
        {
            try
            {
                long received = 0;
                long sent = 0;
                foreach (var ni in NetworkInterface.GetAllNetworkInterfaces())
                {
                    if (ni.OperationalStatus == OperationalStatus.Up &&
                        ni.NetworkInterfaceType != NetworkInterfaceType.Loopback)
                    {
                        var stats = ni.GetIPStatistics();
                        received += stats.BytesReceived;
                        sent += stats.BytesSent;
                    }
                }
                return (received, sent);
            }
            catch
            {
                return (0, 0);
            }
        }

        private (long TotalBytes, long UsedBytes, long AvailableBytes) GetSystemMemoryInfo()
        {
            try
            {
                if (File.Exists("/proc/meminfo"))
                {
                    long memTotal = 0;
                    long memAvailable = 0;

                    foreach (var line in File.ReadLines("/proc/meminfo"))
                    {
                        if (line.StartsWith("MemTotal:"))
                        {
                            memTotal = ParseMemInfoLine(line);
                        }
                        else if (line.StartsWith("MemAvailable:"))
                        {
                            memAvailable = ParseMemInfoLine(line);
                        }

                        if (memTotal > 0 && memAvailable > 0)
                            break;
                    }

                    if (memTotal > 0)
                    {
                        var used = memTotal - memAvailable;
                        return (memTotal * 1024, used * 1024, memAvailable * 1024);
                    }
                }
            }
            catch
            {
                // Fallback if /proc/meminfo is not available
            }

            return (0, 0, 0);
        }

        private long ParseMemInfoLine(string line)
        {
            var parts = line.Split(new[] { ' ', '\t' }, StringSplitOptions.RemoveEmptyEntries);
            if (parts.Length >= 2 && long.TryParse(parts[1], out var value))
            {
                return value;
            }
            return 0;
        }

        public override void Dispose()
        {
            _currentProcess?.Dispose();
            base.Dispose();
        }
    }
}