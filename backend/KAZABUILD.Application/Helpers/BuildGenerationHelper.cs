using KAZABUILD.Domain.Entities.Components.Components;
using Microsoft.EntityFrameworkCore;
using System.Linq.Expressions;

namespace KAZABUILD.Application.Helpers
{
    /// <summary>
    /// Helper that contains functions used to simplify build generation.
    /// </summary>
    public static class BuildGenerationHelper
    {
        /// <summary>
        /// Calculates minimum and maximum allocated budget to a component.
        /// </summary>
        /// <param name="ratio"></param>
        /// <param name="totalRatio"></param>
        /// <param name="minBudget"></param>
        /// <param name="maxBudget"></param>
        /// <returns></returns>
        public static (float Min, float Max) AllocateBudget(float ratio, float totalRatio, float minBudget, float maxBudget)
        {
            float baseAmount = ratio / totalRatio;
            float min = baseAmount * minBudget * 0.92f;
            float max = baseAmount * maxBudget * 1.08f;
            return (min, max);
        }

        //Stable database keys for questionnaire questions
        public const string UsageQuestionKey = "quiz_q_01_usage";
        public const string WorkloadQuestionKey = "quiz_q_02_workload";
        public const string PriorityQuestionKey = "quiz_q_03_priority";
        public const string BudgetQuestionKey = "quiz_q_04_budget";

        /// <summary>
        /// Direct PLN budget ranges mapped to budget answer keys.
        /// </summary>
        public static Dictionary<string, (float Min, float Max)> BudgetBoundsPln = new(StringComparer.OrdinalIgnoreCase)
        {
            ["budget_01_entry"] = (2000.0f, 3200.0f),
            ["budget_02_balanced"] = (3200.0f, 4800.0f),
            ["budget_03_mid_high"] = (4800.0f, 7000.0f),
            ["budget_04_performance"] = (7000.0f, 10500.0f),
            ["budget_05_enthusiast"] = (10500.0f, 15000.0f)
        };

        /// <summary>
        /// Dictionaries containing score adjustments for components.
        /// Follows this metric:
        /// 5 - extremely necessary
        /// 4 - really necessary
        /// 3 - necessary
        /// 2 - can be just alright
        /// 1 - anything will suffice
        /// </summary>
        public static Dictionary<string, ComponentAdjustment> UsageAdjustments = new(StringComparer.OrdinalIgnoreCase)
        {
            ["usage_everyday"] = new(gpu: 1, cpu: 3, memory: 3, storage: 3, monitor: 2, cooler: 1),
            ["usage_gaming"] = new(gpu: 5, cpu: 4, memory: 4, storage: 3, monitor: 4, cooler: 3),
            ["usage_creative"] = new(gpu: 4, cpu: 4, memory: 5, storage: 5, monitor: 4, cooler: 3),
            ["usage_3d_engineering"] = new(gpu: 5, cpu: 5, memory: 5, storage: 4, monitor: 4, cooler: 4),
            ["usage_coding_ai"] = new(gpu: 4, cpu: 5, memory: 5, storage: 5, monitor: 2, cooler: 4),
            ["usage_streaming_audio"] = new(gpu: 4, cpu: 5, memory: 4, storage: 4, monitor: 3, cooler: 4)
        };

        public static Dictionary<string, ComponentAdjustment> WorkloadAdjustments = new(StringComparer.OrdinalIgnoreCase)
        {
            ["workload_light"] = new(gpu: 1, cpu: 2, memory: 2, storage: 2, monitor: 2, cooler: 1),
            ["workload_moderate"] = new(gpu: 3, cpu: 3, memory: 3, storage: 3, monitor: 3, cooler: 2),
            ["workload_heavy"] = new(gpu: 4, cpu: 4, memory: 4, storage: 4, monitor: 3, cooler: 3),
            ["workload_pro"] = new(gpu: 5, cpu: 5, memory: 5, storage: 5, monitor: 4, cooler: 4)
        };

        public static Dictionary<string, ComponentAdjustment> PriorityAdjustments = new(StringComparer.OrdinalIgnoreCase)
        {
            ["priority_graphics"] = new(gpu: 5, cpu: 2, memory: 1, storage: 0, monitor: 4, cooler: 2),
            ["priority_multitasking"] = new(gpu: 0, cpu: 5, memory: 5, storage: 2, monitor: 0, cooler: 2),
            ["priority_quiet"] = new(gpu: 1, cpu: 1, memory: 0, storage: 1, monitor: 0, cooler: 5),
            ["priority_reliability"] = new(gpu: 0, cpu: 1, memory: 3, storage: 5, monitor: 0, cooler: 2),
            ["priority_looks"] = new(gpu: 1, cpu: 0, memory: 1, storage: 0, monitor: 2, cooler: 2)
        };

        /// <summary>
        /// Additional model for assigning the adjustments.
        /// </summary>
        /// <param name="gpu"></param>
        /// <param name="cpu"></param>
        /// <param name="memory"></param>
        /// <param name="storage"></param>
        /// <param name="monitor"></param>
        /// <param name="cooler"></param>
        public class ComponentAdjustment(int gpu, int cpu, int memory, int storage, int monitor, int cooler)
        {
            public readonly int gpu = gpu;
            public readonly int cpu = cpu;
            public readonly int memory = memory;
            public readonly int storage = storage;
            public readonly int monitor = monitor;
            public readonly int cooler = cooler;
        }

        /// <summary>
        /// Additional entity framework query extension method for sorting based on a conditional.
        /// </summary>
        /// <typeparam name="T"></typeparam>
        /// <typeparam name="TKey"></typeparam>
        /// <param name="source"></param>
        /// <param name="condition"></param>
        /// <param name="keySelector"></param>
        /// <returns></returns>
        public static IOrderedQueryable<T> OrderByIf<T, TKey>(this IQueryable<T> source, bool condition, Expression<Func<T, TKey>> keySelector)
        {
            return condition ? source.OrderBy(keySelector) : source.OrderBy(_ => 0);
        }

        /// <summary>
        /// Additional entity framework query extension method for sorting in descending order based on a conditional.
        /// </summary>
        /// <typeparam name="T"></typeparam>
        /// <typeparam name="TKey"></typeparam>
        /// <param name="source"></param>
        /// <param name="condition"></param>
        /// <param name="keySelector"></param>
        /// <returns></returns>
        public static IOrderedQueryable<T> OrderByDescendingIf<T, TKey>(this IQueryable<T> source, bool condition, Expression<Func<T, TKey>> keySelector)
        {
            return condition ? source.OrderByDescending(keySelector) : source.OrderBy(_ => 0);
        }

        /// <summary>
        /// Additional entity framework query extension method for applying secondary sorting based on a conditional.
        /// </summary>
        /// <typeparam name="T"></typeparam>
        /// <typeparam name="TKey"></typeparam>
        /// <param name="source"></param>
        /// <param name="condition"></param>
        /// <param name="keySelector"></param>
        /// <returns></returns>
        public static IOrderedQueryable<T> ThenByIf<T, TKey>(this IOrderedQueryable<T> source, bool condition, Expression<Func<T, TKey>> keySelector)
        {
            return condition ? source.ThenBy(keySelector) : source;
        }

        /// <summary>
        /// Additional entity framework query extension method for applying secondary sorting in descending order based on a conditional.
        /// </summary>
        /// <typeparam name="T"></typeparam>
        /// <typeparam name="TKey"></typeparam>
        /// <param name="source"></param>
        /// <param name="condition"></param>
        /// <param name="keySelector"></param>
        /// <returns></returns>
        public static IOrderedQueryable<T> ThenByDescendingIf<T, TKey>(this IOrderedQueryable<T> source, bool condition, Expression<Func<T, TKey>> keySelector)
        {
            return condition ? source.ThenByDescending(keySelector) : source;
        }

        /// <summary>
        /// Helper method to find a priced component within a target price range,
        /// expanding symmetrically on fallback and anchoring to the closest price if needed.
        /// </summary>
        /// <typeparam name="T"></typeparam>
        /// <param name="baseQuery"></param>
        /// <param name="minPrice"></param>
        /// <param name="maxPrice"></param>
        /// <param name="orderBy"></param>
        /// <returns></returns>
        public async static Task<T?> FindComponentAsync<T>(IQueryable<T> baseQuery, double minPrice, double maxPrice, Func<IQueryable<T>, IOrderedQueryable<T>>? orderBy = null) where T : BaseComponent
        {
            //Switch to in-memory filtering
            var candidates = await baseQuery
                .AsNoTracking()
                .ToListAsync();

            //Return null if no components found at all
            if (candidates.Count == 0)
                return null;

            //Keep only components with a valid positive latest price
            var pricedCandidates = candidates
                .Select(c => new
                {
                    Component = c,
                    LatestPrice = c.Prices
                        .Where(p => p.Price > 0)
                        .OrderByDescending(p => p.FetchedAt)
                        .Select(p => (double?)p.Price)
                        .FirstOrDefault()
                })
                .Where(x => x.LatestPrice.HasValue)
                .Select(x => new
                {
                    x.Component,
                    Price = x.LatestPrice!.Value
                })
                .ToList();

            //Return null if no priced components are available
            if (pricedCandidates.Count == 0)
                return null;

            //Calculate target midpoint and symmetric expansion step
            double currentMin = Math.Max(0.0, minPrice);
            double currentMax = Math.Max(currentMin, maxPrice);
            double targetMidpoint = (currentMin + currentMax) / 2.0;
            double expandStep = Math.Max((currentMax - currentMin) * 0.5, targetMidpoint * 0.15);

            //Try expanding the budget window outward up to 6 times
            for (int step = 0; step < 6; step++)
            {
                var validCandidates = pricedCandidates
                    .Where(x => x.Price >= currentMin && x.Price <= currentMax)
                    .Select(x => x.Component)
                    .ToList();

                if (validCandidates.Count > 0)
                {
                    //Apply priority sorting when requested, otherwise pick randomly within budget
                    if (orderBy != null)
                    {
                        var sortedPool = orderBy(validCandidates.AsQueryable()).Take(15).ToList();
                        return sortedPool[Random.Shared.Next(sortedPool.Count)];
                    }

                    return validCandidates[Random.Shared.Next(validCandidates.Count)];
                }

                //Expand both bounds symmetrically
                currentMin = Math.Max(0.0, currentMin - expandStep);
                currentMax += expandStep;
            }

            //Final fallback: anchor to the compatible candidates closest to the target price midpoint
            var closestCandidates = pricedCandidates
                .OrderBy(x => Math.Abs(x.Price - targetMidpoint))
                .Take(10)
                .Select(x => x.Component)
                .ToList();

            if (orderBy != null)
            {
                var sortedClosest = orderBy(closestCandidates.AsQueryable()).Take(5).ToList();
                return sortedClosest[Random.Shared.Next(sortedClosest.Count)];
            }

            var topClosest = closestCandidates.Take(5).ToList();
            return topClosest[Random.Shared.Next(topClosest.Count)];
        }
    }
}
