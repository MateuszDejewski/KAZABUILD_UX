using KAZABUILD.Application.DTOs.Builds.Build;
using KAZABUILD.Application.Helpers;
using KAZABUILD.Application.Interfaces;
using KAZABUILD.Application.Security;
using KAZABUILD.Domain.Entities.Builds;
using KAZABUILD.Domain.Entities.Components.Components;
using KAZABUILD.Domain.Entities.Users;
using KAZABUILD.Domain.Enums;
using KAZABUILD.Infrastructure.Data;

using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Caching.Memory;
using Microsoft.VisualBasic;
using System.Linq;
using System.Linq.Dynamic.Core;
using System.Security.Claims;
using System.Text.Json;

namespace KAZABUILD.API.Controllers.Builds
{
    /// <summary>
    /// Controller for Build related endpoints.
    /// The users, administration and the system can all send them.
    /// Includes protections for different statuses.
    /// </summary>
    /// <param name="db"></param>
    /// <param name="logger"></param>
    /// <param name="publisher"></param>
    [ApiController]
    [Route("[controller]")]
    public class BuildsController(KAZABUILDDBContext db, ILoggerService logger, IRabbitMQPublisher publisher) : ControllerBase
    {
        //Services used in the controller
        private readonly KAZABUILDDBContext _db = db;
        private readonly ILoggerService _logger = logger;
        private readonly IRabbitMQPublisher _publisher = publisher;

        /// <summary>
        /// API Endpoint for creating a new Build.
        /// Used to create a draft of the build for users.
        /// Admins can create any status.
        /// </summary>
        /// <param name="dto"></param>
        /// <returns></returns>
        [HttpPost("add")]
        [Authorize(Policy = "AllUsers")]
        public async Task<IActionResult> AddBuild([FromBody] CreateBuildDto dto)
        {
            //Get user id from the request
            var currentUserId = Guid.Parse(User.FindFirstValue(ClaimTypes.NameIdentifier)!);
            var currentUserRole = Enum.Parse<UserRole>(User.FindFirstValue(ClaimTypes.Role)!);

            //Get the IP from request
            var ip = HttpContext.Request.Headers["X-Forwarded-For"].FirstOrDefault()
                ?? HttpContext.Connection.RemoteIpAddress?.ToString();

            //Check if the user exists
            var user = await _db.Users.FirstOrDefaultAsync(u => u.Id == dto.UserId);
            if (user == null)
            {
                //Log failure
                await _logger.LogAsync(
                    currentUserId,
                    "POST",
                    "Build",
                    ip,
                    Guid.Empty,
                    PrivacyLevel.WARNING,
                    "Operation Failed - User Doesn't Exist"
                );

                //Return proper error response
                return BadRequest(new { message = "User not found!" });
            }

            //Check if current user has admin permissions or if they are creating a build for themselves
            var isPrivileged = RoleGroups.Admins.Contains(currentUserRole.ToString());
            var isSelf = currentUserId == dto.UserId;

            //Check if the user has correct permission
            if (!isPrivileged && !isSelf)
            {
                //Log failure
                await _logger.LogAsync(
                    currentUserId,
                    "POST",
                    "Build",
                    ip,
                    Guid.Empty,
                    PrivacyLevel.WARNING,
                    "Operation Failed - Unauthorized Access"
                );

                //Return proper unauthorized response
                return Forbid();
            }

            //Create a build to add
            Build build = new()
            {
                UserId = dto.UserId,
                Name = dto.Name,
                Description = dto.Description,
                Status = isPrivileged ? dto.Status : BuildStatus.DRAFT,
                PublishedAt = isPrivileged && dto.Status != BuildStatus.DRAFT ? dto.PublishedAt : null,
                DatabaseEntryAt = DateTime.UtcNow,
                LastEditedAt = DateTime.UtcNow
            };

            //Add the build to the database
            _db.Builds.Add(build);

            //Save changes to the database
            await _db.SaveChangesAsync();

            //Log the creation
            await _logger.LogAsync(
                currentUserId,
                "POST",
                "Build",
                ip,
                build.Id,
                PrivacyLevel.INFORMATION,
                "Successful Operation - New Build Created"
            );

            //Publish RabbitMQ event
            await _publisher.PublishAsync("build.created", new
            {
                buildId = build.Id,
                createdBy = currentUserId
            });

            //Return success response
            return Ok(new { build = "Build sent successfully!", id = build.Id });
        }

        /// <summary>
        /// API endpoint for updating the selected Build.
        /// User can modify all fields as well as transfer ownership.
        /// </summary>
        /// <param name="id"></param>
        /// <param name="dto"></param>
        /// <returns></returns>
        [HttpPut("{id:Guid}")]
        [Authorize(Policy = "AllUsers")]
        public async Task<IActionResult> UpdateBuild(Guid id, [FromBody] UpdateBuildDto dto)
        {
            //Get user id and claims from the request
            var currentUserId = Guid.Parse(User.FindFirstValue(ClaimTypes.NameIdentifier)!);
            var currentUserRole = Enum.Parse<UserRole>(User.FindFirstValue(ClaimTypes.Role)!);

            //Get the IP from request
            var ip = HttpContext.Request.Headers["X-Forwarded-For"].FirstOrDefault()
                ?? HttpContext.Connection.RemoteIpAddress?.ToString();

            //Get the build to edit
            var build = await _db.Builds.FirstOrDefaultAsync(b => b.Id == id);
            //Check if the build exists
            if (build == null)
            {
                //Log failure
                await _logger.LogAsync(
                    currentUserId,
                    "PUT",
                    "Build",
                    ip,
                    id,
                    PrivacyLevel.WARNING,
                    "Operation Failed - No Such Build"
                );

                //Return not found response
                return NotFound(new { build = "Build not found!" });
            }

            //Check if current user has admin permissions or if they are modifying their own build
            var isPrivileged = RoleGroups.Admins.Contains(currentUserRole.ToString());
            var isSelf = currentUserId == build.UserId;

            //Return unauthorized access exception if the user does not have the correct permissions
            if (!isSelf && !isPrivileged)
            {
                //Log failure
                await _logger.LogAsync(
                    currentUserId,
                    "PUT",
                    "User",
                    ip,
                    id,
                    PrivacyLevel.WARNING,
                    "Operation Failed - Unauthorized Access"
                );

                //Return forbidden response
                return Forbid();
            }

            //Check if the user isn't modifying an auto-generated build
            if (!isPrivileged && build.Status == BuildStatus.GENERATED)
            {
                //Log failure
                await _logger.LogAsync(
                    currentUserId,
                    "POST",
                    "BuildComponent",
                    ip,
                    Guid.Empty,
                    PrivacyLevel.WARNING,
                    "Operation Failed - Invalid Build Status"
                );

                //Return proper error response
                return BadRequest(new { message = "Users cannot modify auto-generated builds!" });
            }

            //Track changes for logging
            var changedFields = new List<string>();

            //Update allowed fields
            if (dto.UserId != null)
            {
                changedFields.Add("UserId: " + build.UserId);

                build.UserId = (Guid)dto.UserId;
            }
            if (!string.IsNullOrWhiteSpace(dto.Description))
            {
                changedFields.Add("Description: " + build.Description);

                build.Description = dto.Description;
            }
            if (!string.IsNullOrWhiteSpace(dto.Name))
            {
                changedFields.Add("Name: " + build.Name);

                build.Name = dto.Name;
            }
            if (dto.Status != null && dto.Status != build.Status && (dto.Status == BuildStatus.DRAFT || dto.Status == BuildStatus.PUBLISHED || isPrivileged))
            {
                changedFields.Add("Status: " + build.Status);

                build.Status = (BuildStatus)dto.Status;

                if (dto.Status == BuildStatus.PUBLISHED)
                {
                    changedFields.Add("PublishedAt: " + build.PublishedAt);

                    build.PublishedAt = isPrivileged && dto.PublishedAt != null ? dto.PublishedAt : DateTime.UtcNow;
                }
            }
            if (isPrivileged)
            {
                if (dto.Note != null)
                {
                    changedFields.Add("Note: " + build.Note);

                    if (string.IsNullOrWhiteSpace(dto.Note))
                        build.Note = null;
                    else
                        build.Note = dto.Note;
                }
            }

            //Update edit timestamp
            build.LastEditedAt = DateTime.UtcNow;

            //Update the build
            _db.Builds.Update(build);

            //Save changes to the database
            await _db.SaveChangesAsync();

            //Logging description with all the changed fields
            var description = changedFields.Count > 0 ? $"Updated Fields: {string.Join(", ", changedFields)}" : "No Fields Changed";

            //Log the update
            await _logger.LogAsync(
                currentUserId,
                "PUT",
                "Build",
                ip,
                build.Id,
                PrivacyLevel.INFORMATION,
                $"Successful Operation - {description}"
            );

            //Publish RabbitMQ event
            await _publisher.PublishAsync("build.updated", new
            {
                buildId = id,
                updatedBy = currentUserId
            });

            //Return success response
            return Ok(new { build = "Build updated successfully!" });
        }

        /// <summary>
        /// API endpoint for getting the Build specified by id,
        /// different level of information returned based on privileges.
        /// </summary>
        /// <param name="id"></param>
        /// <returns></returns>
        [HttpGet("{id:Guid}")]
        [Authorize(Policy = "AllUsers")]
        public async Task<ActionResult<BuildResponseDto>> GetBuild(Guid id)
        {
            //Get user id and claims from the request
            var currentUserId = Guid.Parse(User.FindFirstValue(ClaimTypes.NameIdentifier)!);
            var currentUserRole = Enum.Parse<UserRole>(User.FindFirstValue(ClaimTypes.Role)!);

            //Get the IP from request
            var ip = HttpContext.Request.Headers["X-Forwarded-For"].FirstOrDefault()
                ?? HttpContext.Connection.RemoteIpAddress?.ToString();

            //Get the build to return
            var build = await _db.Builds.FirstOrDefaultAsync(b => b.Id == id);
            if (build == null)
            {
                //Log failure
                await _logger.LogAsync(
                    currentUserId,
                    "GET",
                    "Build",
                    ip,
                    id,
                    PrivacyLevel.WARNING,
                    "Operation Failed - No Such Build"
                );

                //Return not found response
                return NotFound(new { build = "Build not found!" });
            }

            //Log Description string declaration
            string logDescription;

            //Declare response variable
            BuildResponseDto response;

            //Check if current user is getting themselves or if they have admin permissions
            var isSelf = currentUserId == build.UserId;
            var isPrivileged = RoleGroups.Admins.Contains(currentUserRole.ToString());

            //Return an unauthorized response if the user doesn't have correct privileges
            if (!isSelf && !isPrivileged && (build.Status == BuildStatus.DRAFT || build.Status == BuildStatus.GENERATED))
            {
                //Log failure
                await _logger.LogAsync(
                    currentUserId,
                    "GET",
                    "Build",
                    ip,
                    id,
                    PrivacyLevel.WARNING,
                    "Operation Failed - Unauthorized Access"
                );

                //Return not found response
                return Forbid();
            }

            //Check if has admin privilege
            if (!isPrivileged)
            {
                //Change log description
                logDescription = "Successful Operation - User Access";

                //Create build response
                response = new BuildResponseDto
                {
                    Id = build.Id,
                    UserId = build.UserId,
                    Name = build.Name,
                    Description = build.Description,
                    Status = build.Status,
                    PublishedAt = build.PublishedAt
                };
            }
            else
            {
                //Change log description
                logDescription = "Successful Operation - Admin Access";

                //Create build response
                response = new BuildResponseDto
                {
                    Id = build.Id,
                    UserId = build.UserId,
                    Name = build.Name,
                    Description = build.Description,
                    Status = build.Status,
                    PublishedAt = build.PublishedAt,
                    DatabaseEntryAt = build.DatabaseEntryAt,
                    LastEditedAt = build.LastEditedAt,
                    Note = build.Note
                };
            }

            //Log success
            await _logger.LogAsync(
                currentUserId,
                "GET",
                "Build",
                ip,
                id,
                PrivacyLevel.INFORMATION,
                logDescription
            );

            //Publish RabbitMQ event
            await _publisher.PublishAsync("build.got", new
            {
                buildId = id,
                gotBy = currentUserId
            });

            //Return the build
            return Ok(response);
        }

        /// <summary>
        /// API endpoint for getting Builds with pagination and search,
        /// different level of information returned based on privileges.
        /// </summary>
        /// <param name="dto"></param>
        /// <returns></returns>
        [HttpPost("get")]
        [Authorize(Policy = "AllUsers")]
        public async Task<ActionResult<IEnumerable<BuildResponseDto>>> GetBuilds([FromBody] GetBuildDto dto)
        {
            //Get build id and claims from the request
            var currentUserId = Guid.Parse(User.FindFirstValue(ClaimTypes.NameIdentifier)!);
            var currentUserRole = Enum.Parse<UserRole>(User.FindFirstValue(ClaimTypes.Role)!);

            //Get the IP from request
            var ip = HttpContext.Request.Headers["X-Forwarded-For"].FirstOrDefault()
                ?? HttpContext.Connection.RemoteIpAddress?.ToString();

            //Check if current user has admin permissions
            var isPrivileged = RoleGroups.Admins.Contains(currentUserRole.ToString());

            //Declare the query
            var query = _db.Builds.AsNoTracking();

            //Filter by the variables if included
            if (dto.UserId != null)
            {
                query = query.Where(b => dto.UserId.Contains(b.UserId));
            }
            if (dto.Name != null)
            {
                query = query.Where(b => dto.Name.Contains(b.Name));
            }
            if (dto.Status != null)
            {
                query = query.Where(b => dto.Status.Contains(b.Status));
            }
            if (dto.Tag != null)
            {
                query = query.Include(b => b.BuildTags).ThenInclude(t => t.Tag).Where(b => b.BuildTags.Any(t => dto.Tag.Contains(t.Tag!.Name)));
            }

            //Apply search based on provided query string
            if (!string.IsNullOrWhiteSpace(dto.Query))
            {
                query = query.Include(b => b.User).Search(dto.Query, b => b.Name, b => b.Status, b => b.Description, b => b.User!.DisplayName);
            }

            //Order by specified field if provided
            if (!string.IsNullOrWhiteSpace(dto.OrderBy))
            {
                query = query.OrderBy($"{dto.OrderBy} {dto.SortDirection}");
            }

            //Get builds with paging
            if (dto.Paging && dto.Page != null && dto.PageLength != null)
            {
                query = query
                    .Skip(((int)dto.Page - 1) * (int)dto.PageLength)
                    .Take((int)dto.PageLength);
            }

            //Log Description string declaration
            string logDescription;

            List<Build> builds = await query.Where(b => b.UserId == currentUserId || isPrivileged || (b.Status != BuildStatus.DRAFT && b.Status != BuildStatus.GENERATED)).ToListAsync();

            //Declare response variable
            List<BuildResponseDto> responses;

            //Check what permissions user has and return respective information
            if (!isPrivileged) //Return user knowledge if no privileges
            {
                //Change log description
                logDescription = "Successful Operation - User Access, Multiple Builds";

                //Create a build response list
                responses = [.. builds.Select(build =>
                {
                    //Return a follow response
                    return new BuildResponseDto
                    {
                        Id = build.Id,
                        UserId = build.UserId,
                        Name = build.Name,
                        Description = build.Description,
                        Status = build.Status,
                        PublishedAt = build.PublishedAt
                    };
                })];
            }
            else //Return admin knowledge if has privileges
            {
                //Change log description
                logDescription = "Successful Operation - Admin Access, Multiple Builds";

                //Create a build response list
                responses = [.. builds.Select(build => new BuildResponseDto
                {
                    Id = build.Id,
                    UserId = build.UserId,
                    Name = build.Name,
                    Description = build.Description,
                    Status = build.Status,
                    PublishedAt = build.PublishedAt,
                    DatabaseEntryAt = build.DatabaseEntryAt,
                    LastEditedAt = build.LastEditedAt,
                    Note = build.Note
                })];

            }

            //Log success
            await _logger.LogAsync(
                currentUserId,
                "GET",
                "Build",
                ip,
                Guid.Empty,
                PrivacyLevel.INFORMATION,
                logDescription
            );

            //Publish RabbitMQ event
            await _publisher.PublishAsync("build.gotBuilds", new
            {
                buildIds = builds.Select(b => b.Id),
                gotBy = currentUserId
            });

            //Return the builds
            return Ok(responses);
        }

        /// <summary>
        /// API endpoint for getting Builds with pagination and search,
        /// different level of information returned based on privileges.
        /// </summary>
        /// <param name="dto"></param>
        /// <returns></returns>
        [HttpPost("get-count")]
        [Authorize(Policy = "AllUsers")]
        public async Task<ActionResult<IEnumerable<BuildResponseDto>>> GetBuildsCount([FromBody] GetBuildDto dto)
        {
            //Get build id and claims from the request
            var currentUserId = Guid.Parse(User.FindFirstValue(ClaimTypes.NameIdentifier)!);
            var currentUserRole = Enum.Parse<UserRole>(User.FindFirstValue(ClaimTypes.Role)!);

            //Get the IP from request
            var ip = HttpContext.Request.Headers["X-Forwarded-For"].FirstOrDefault()
                ?? HttpContext.Connection.RemoteIpAddress?.ToString();

            //Check if current user has admin permissions
            var isPrivileged = RoleGroups.Admins.Contains(currentUserRole.ToString());

            //Declare the query
            var query = _db.Builds.AsNoTracking();

            //Filter by the variables if included
            if (dto.UserId != null)
            {
                query = query.Where(b => dto.UserId.Contains(b.UserId));
            }
            if (dto.Name != null)
            {
                query = query.Where(b => dto.Name.Contains(b.Name));
            }
            if (dto.Status != null)
            {
                query = query.Where(b => dto.Status.Contains(b.Status));
            }
            if (dto.Tag != null)
            {
                query = query.Include(b => b.BuildTags).ThenInclude(t => t.Tag).Where(b => b.BuildTags.Any(t => dto.Tag.Contains(t.Tag!.Name)));
            }

            //Apply search based on provided query string
            if (!string.IsNullOrWhiteSpace(dto.Query))
            {
                query = query.Include(b => b.User).Search(dto.Query, b => b.Name, b => b.Status, b => b.Description, b => b.User!.DisplayName);
            }

            //Order by specified field if provided
            if (!string.IsNullOrWhiteSpace(dto.OrderBy))
            {
                query = query.OrderBy($"{dto.OrderBy} {dto.SortDirection}");
            }

            //Get builds with paging
            if (dto.Paging && dto.Page != null && dto.PageLength != null)
            {
                query = query
                    .Skip(((int)dto.Page - 1) * (int)dto.PageLength)
                    .Take((int)dto.PageLength);
            }

            //Count the amount of builds to return as views
            var views = await query.CountAsync();

            //Log success
            await _logger.LogAsync(
                currentUserId,
                "GET",
                "Builds",
                ip,
                Guid.Empty,
                PrivacyLevel.INFORMATION,
                "Operation Successful - Builds Counted"
            );

            //Publish RabbitMQ event
            await _publisher.PublishAsync("builds.gotBuildsCount", new
            {
                count = views,
                gotBy = currentUserId
            });

            //Return the views amount
            return Ok(views);
        }

        /// <summary>
        /// API endpoint for deleting the selected Build.
        /// </summary>
        /// <param name="id"></param>
        /// <returns></returns>
        [HttpDelete("{id:Guid}")]
        [Authorize(Policy = "AllUsers")]
        public async Task<IActionResult> DeleteBuild(Guid id)
        {
            //Get build id and role from the request claims
            var currentUserId = Guid.Parse(User.FindFirstValue(ClaimTypes.NameIdentifier)!);
            var currentUserRole = Enum.Parse<UserRole>(User.FindFirstValue(ClaimTypes.Role)!);

            //Get the IP from request
            var ip = HttpContext.Request.Headers["X-Forwarded-For"].FirstOrDefault()
                ?? HttpContext.Connection.RemoteIpAddress?.ToString();

            //Get the build to delete
            var build = await _db.Builds
                .AsSplitQuery()
                .Include(b => b.Images)
                .Include(b => b.Comments)
                    .ThenInclude(c => c.ChildComments)
                .Include(b => b.Comments)
                    .ThenInclude(c => c.Images)
                .Include(b => b.Components)
                .Include(b => b.Interactions)
                .FirstOrDefaultAsync(b => b.Id == id);
            if (build == null)
            {
                //Log failure
                await _logger.LogAsync(
                    currentUserId,
                    "DELETE",
                    "Build",
                    ip,
                    id,
                    PrivacyLevel.WARNING,
                    "Operation Failed - No Such Build"
                );

                //Return not found response
                return NotFound(new { build = "Build not found!" });
            }

            //Check if current user has admin permissions or if they are deleting their own build
            var isPrivileged = RoleGroups.Admins.Contains(currentUserRole.ToString());
            var isSelf = currentUserId == build.UserId;

            //Return an unauthorized response if the user doesn't have correct privileges
            if (!isSelf && !isPrivileged)
            {
                //Log failure
                await _logger.LogAsync(
                    currentUserId,
                    "GET",
                    "Build",
                    ip,
                    id,
                    PrivacyLevel.WARNING,
                    "Operation Failed - Unauthorized Access"
                );

                //Return not found response
                return Forbid();
            }

            //Remove all related images
            if (build.Images.Count != 0)
            {
                foreach (var image in build.Images)
                {
                    //Remove the file from the file system
                    if (System.IO.File.Exists(image.Location))
                        System.IO.File.Delete(image.Location);
                }

                //Delete all related images
                _db.Images.RemoveRange(build.Images);
            }

            //Remove all related comments
            if (build.Comments.Count != 0)
            {
                foreach (var comment in build.Comments)
                {
                    //Remove all related images
                    if (comment.Images.Count != 0)
                    {
                        foreach (var image in comment.Images)
                        {
                            //Remove the file from the file system
                            if (System.IO.File.Exists(image.Location))
                                System.IO.File.Delete(image.Location);
                        }

                        //Delete all related images
                        _db.Images.RemoveRange(comment.Images);
                    }

                    //Set the ParentCommentId field to null for all children
                    foreach (var child in comment.ChildComments)
                    {
                        child.ParentCommentId = null;
                    }

                    //Delete the userComment
                    _db.UserComments.Remove(comment);
                }
            }

            //Handle deleting build tags to avoid conflicts with cascade deletes
            //Get all tags
            var tags = await _db.BuildTags.Where(f => f.BuildId == build.Id).ToListAsync();

            //Remove all related tags
            if (tags.Count != 0)
            {
                _db.BuildTags.RemoveRange(tags);
            }

            //Set all related interactions foreign key field to null
            if (build.Interactions.Count != 0)
            {
                foreach (var interaction in build.Interactions)
                {
                    interaction.BuildId = null;
                }
            }

            //Remove all components from build
            if (build.Components.Count != 0)
            {
                _db.BuildComponents.RemoveRange(build.Components);
            }

            //Delete the build
            _db.Builds.Remove(build);

            //Save changes to the database
            await _db.SaveChangesAsync();

            //Log the update
            await _logger.LogAsync(
                currentUserId,
                "DELETE",
                "Build",
                ip,
                build.Id,
                PrivacyLevel.INFORMATION,
                "Successful Operation"
            );

            //Publish RabbitMQ event
            await _publisher.PublishAsync("build.deleted", new
            {
                buildId = id,
                deletedBy = currentUserId
            });

            //Return success response
            return Ok(new { build = "Build deleted successfully!" });
        }

        /// <summary>
        /// API Endpoint for generating 3 tailored PC Builds based on the user's questionnaire answers.
        /// Stores a structured JSON summary inside each build's Description for frontend localization.
        /// </summary>
        /// <returns></returns>
        [HttpPost("generate")]
        [Authorize(Policy = "AllUsers")]
        public async Task<IActionResult> GenerateBuilds()
        {
            //Get user id from the request
            var currentUserId = Guid.Parse(User.FindFirstValue(ClaimTypes.NameIdentifier)!);
            var currentUserRole = Enum.Parse<UserRole>(User.FindFirstValue(ClaimTypes.Role)!);

            //Get the IP from request
            var ip = HttpContext.Request.Headers["X-Forwarded-For"].FirstOrDefault()
                ?? HttpContext.Connection.RemoteIpAddress?.ToString();

            //Check if the user exists
            var user = await _db.Users.FirstOrDefaultAsync(u => u.Id == currentUserId);
            if (user == null)
            {
                //Log failure
                await _logger.LogAsync(
                    currentUserId,
                    "POST",
                    "Build",
                    ip,
                    Guid.Empty,
                    PrivacyLevel.WARNING,
                    "Operation Failed - User Doesn't Exist"
                );

                //Return proper error response
                return BadRequest(new { message = "User not found!" });
            }

            //Get user preferences
            var answers = await _db.UserAnswers
                .OrderByDescending(a => a.DatabaseEntryAt)
                .Include(a => a.UserPreferenceAnswer)
                    .ThenInclude(pa => pa.UserPreference)
                .Where(u => u.UserId == currentUserId)
                .ToListAsync();

            //Helper for removing unnecessary whitespace and normalizing keys
            static string NormalizeKey(string key) => key.Trim();

            //Dictionary grouping user answers by question key
            var answersByQuestion = answers
                .Where(a => a.UserPreferenceAnswer?.UserPreference?.Question != null)
                .GroupBy
                (
                    a => NormalizeKey(a.UserPreferenceAnswer!.UserPreference!.Question),
                    StringComparer.OrdinalIgnoreCase
                )
                .ToDictionary
                (
                    g => g.Key,
                    g => g.Select(entry => entry.UserPreferenceAnswer!).ToList(),
                    StringComparer.OrdinalIgnoreCase
                );

            //Helper for checking if the user has answered a question
            bool HasAnswers(string questionKey) =>
                answersByQuestion.ContainsKey(NormalizeKey(questionKey));

            //Helper for getting answers for a question or an empty collection as a fallback
            IEnumerable<UserPreferenceAnswer> GetAnswersOrEmpty(string questionKey) =>
                answersByQuestion.TryGetValue(NormalizeKey(questionKey), out var result)
                    ? result
                    : Enumerable.Empty<UserPreferenceAnswer>();

            //Check if the required preferences have been set
            if (!HasAnswers(BuildGenerationHelper.UsageQuestionKey) ||
                !HasAnswers(BuildGenerationHelper.WorkloadQuestionKey) ||
                !HasAnswers(BuildGenerationHelper.BudgetQuestionKey))
            {
                //Log failure
                await _logger.LogAsync(
                    currentUserId,
                    "POST",
                    "Build",
                    ip,
                    Guid.Empty,
                    PrivacyLevel.WARNING,
                    "Operation Failed - UserPreference For This User Doesn't Exist"
                );

                //Return proper error response
                return BadRequest(new { message = "User has not answered the questionnaire!" });
            }

            //Get the answers for each question
            var usageAnswers = GetAnswersOrEmpty(BuildGenerationHelper.UsageQuestionKey).ToList();
            var workloadAnswers = GetAnswersOrEmpty(BuildGenerationHelper.WorkloadQuestionKey).ToList();
            var priorityAnswers = GetAnswersOrEmpty(BuildGenerationHelper.PriorityQuestionKey).ToList();
            var budgetAnswers = GetAnswersOrEmpty(BuildGenerationHelper.BudgetQuestionKey).ToList();

            //Collect normalized answer keys for lookups and summary metadata
            var usageKeys = usageAnswers
                .Select(a => NormalizeKey(a.Answer))
                .Distinct(StringComparer.OrdinalIgnoreCase)
                .ToList();
            var workloadKeys = workloadAnswers
                .Select(a => NormalizeKey(a.Answer))
                .Distinct(StringComparer.OrdinalIgnoreCase)
                .ToList();
            var priorityKeys = priorityAnswers
                .Select(a => NormalizeKey(a.Answer))
                .Distinct(StringComparer.OrdinalIgnoreCase)
                .ToList();

            var usageKeySet = new HashSet<string>(usageKeys, StringComparer.OrdinalIgnoreCase);
            var workloadKeySet = new HashSet<string>(workloadKeys, StringComparer.OrdinalIgnoreCase);
            var priorityKeySet = new HashSet<string>(priorityKeys, StringComparer.OrdinalIgnoreCase);

            //Resolve direct PLN budget bounds from selected budget key(s)
            float minBound = float.MaxValue;
            float maxBound = float.MinValue;

            foreach (var answer in budgetAnswers)
            {
                if (BuildGenerationHelper.BudgetBoundsPln.TryGetValue(NormalizeKey(answer.Answer), out var range))
                {
                    if (range.Min < minBound)
                        minBound = range.Min;

                    if (range.Max > maxBound)
                        maxBound = range.Max;
                }
            }

            //Fallback to balanced PLN range if no recognized budget key was found
            if (minBound == float.MaxValue || maxBound == float.MinValue || minBound >= maxBound)
            {
                minBound = 3200.0f;
                maxBound = 4800.0f;
            }

            //Split the selected PLN budget into 3 sub-ranges (Budget, Balanced, Performance)
            var bounds = new float[4]
            {
                minBound,
                minBound + ((maxBound - minBound) * (1f / 3f)),
                minBound + ((maxBound - minBound) * (2f / 3f)),
                maxBound
            };

            //Tier keys and fallback build names for the 3 generated builds
            string[] tierKeys = ["budget", "balanced", "performance"];
            string[] tierNames = ["Budget Build", "Balanced Build", "Performance Build"];

            //Declare lists for generated builds and their components
            List<Build> generatedBuilds = [];
            List<BuildComponent> pendingBuildComponents = [];

            //Declare failure description for error logging
            var failureDescription = "";

            //Check for generation fail
            bool failed = false;

            //Base timestamp for deterministic ordering across the 3 generated builds
            var generationTime = DateTime.UtcNow;

            //Modern consumer CPU sockets used for build generation
            string[] consumerSockets = ["AM4", "AM5", "LGA1200", "LGA 1200", "LGA1700", "LGA 1700", "LGA1851", "LGA 1851"];

            //Store completed build data so all 3 builds can be sorted by actual price and compared
            var completedBuilds = new List<(
                Build Build,
                decimal TotalPrice,
                decimal CpuPrice,
                decimal GpuPrice,
                CPUComponent Cpu,
                MotherboardComponent Motherboard,
                CoolerComponent Cooler,
                MemoryComponent Memory,
                StorageComponent Storage,
                GPUComponent Gpu,
                PowerSupplyComponent PowerSupply,
                MonitorComponent Monitor,
                bool FilterForQuietFans,
                bool FilterForRGB
            )>();

            //Generate each build
            for (int i = 0; i < 3; i++)
            {
                //Declare realistic base ratios for distributing the build budget across all 10 parts
                float caseRatio = 0.5f;
                float caseFanRatio = 0.15f;
                float coolerRatio = 0.35f;
                float cpuRatio = 1.6f;
                float gpuRatio = 2.8f;
                float memoryRatio = 0.65f;
                float monitorRatio = 1.35f;
                float motherboardRatio = 0.9f;
                float powerSupplyRatio = 0.55f;
                float storageRatio = 0.65f;

                //Declare point values for adjusting ratios based on answers
                int coolerScore = 0;
                int cpuScore = 0;
                int gpuScore = 0;
                int memoryScore = 0;
                int monitorScore = 0;
                int storageScore = 0;

                //Create a build to add
                Build build = new()
                {
                    UserId = currentUserId,
                    Name = tierNames[i],
                    Description = "",
                    Status = BuildStatus.GENERATED,
                    PublishedAt = null,
                    DatabaseEntryAt = generationTime.AddMilliseconds(i),
                    LastEditedAt = generationTime.AddMilliseconds(i)
                };

                //Add the build to the database to obtain its Id
                _db.Builds.Add(build);
                await _db.SaveChangesAsync();

                //Add the build to list for tracking and RabbitMQ publishing
                generatedBuilds.Add(build);

                //Adjust the scores based on the answers (weight primary usage x2 so usage clearly drives allocation)
                foreach (var key in usageKeys)
                {
                    if (BuildGenerationHelper.UsageAdjustments.TryGetValue(key, out var p))
                    {
                        gpuScore += p.gpu * 2;
                        cpuScore += p.cpu * 2;
                        memoryScore += p.memory * 2;
                        storageScore += p.storage * 2;
                        monitorScore += p.monitor * 2;
                        coolerScore += p.cooler * 2;
                    }
                }
                foreach (var key in workloadKeys)
                {
                    if (BuildGenerationHelper.WorkloadAdjustments.TryGetValue(key, out var p))
                    {
                        gpuScore += p.gpu;
                        cpuScore += p.cpu;
                        memoryScore += p.memory;
                        storageScore += p.storage;
                        monitorScore += p.monitor;
                        coolerScore += p.cooler;
                    }
                }
                foreach (var key in priorityKeys)
                {
                    if (BuildGenerationHelper.PriorityAdjustments.TryGetValue(key, out var p))
                    {
                        gpuScore += p.gpu;
                        cpuScore += p.cpu;
                        memoryScore += p.memory;
                        storageScore += p.storage;
                        monitorScore += p.monitor;
                        coolerScore += p.cooler;
                    }
                }

                //Adjust the ratios based on averageScore so usage differences shift budget noticeably
                int totalScore = gpuScore + cpuScore + memoryScore + storageScore + monitorScore + coolerScore;
                if (totalScore > 0)
                {
                    float averageScore = totalScore / 6.0f;
                    const float shiftScale = 0.45f;
                    gpuRatio = MathF.Max(0.4f, gpuRatio * (1f + ((gpuScore - averageScore) / averageScore) * shiftScale));
                    cpuRatio = MathF.Max(0.4f, cpuRatio * (1f + ((cpuScore - averageScore) / averageScore) * shiftScale));
                    memoryRatio = MathF.Max(0.25f, memoryRatio * (1f + ((memoryScore - averageScore) / averageScore) * shiftScale));
                    storageRatio = MathF.Max(0.25f, storageRatio * (1f + ((storageScore - averageScore) / averageScore) * shiftScale));
                    monitorRatio = MathF.Max(0.4f, monitorRatio * (1f + ((monitorScore - averageScore) / averageScore) * shiftScale));
                    coolerRatio = MathF.Max(0.15f, coolerRatio * (1f + ((coolerScore - averageScore) / averageScore) * shiftScale));
                    motherboardRatio = MathF.Max(0.4f, motherboardRatio * (1f + ((((gpuScore + cpuScore) / 2.0f) - averageScore) / averageScore) * (shiftScale * 0.6f)));
                }

                //Apply a distinct hardware focus per tier so all 3 builds offer something different
                if (i == 0)
                {
                    //Tier 0: Practical value, storage, and efficiency focus
                    storageRatio *= 1.12f;
                    powerSupplyRatio *= 1.08f;
                    caseRatio *= 0.85f;
                    coolerRatio *= 0.88f;
                }
                else if (i == 1)
                {
                    //Tier 1: Comfort, quiet operation, and upgradeability focus
                    motherboardRatio *= 1.15f;
                    memoryRatio *= 1.15f;
                    coolerRatio *= 1.15f;
                    powerSupplyRatio *= 1.08f;
                }
                else
                {
                    //Tier 2: Maximum graphics, compute, and display focus
                    gpuRatio *= 1.18f;
                    cpuRatio *= 1.14f;
                    monitorRatio *= 1.10f;
                    caseRatio *= 0.88f;
                }

                //Additional criteria for filtering components
                decimal additionalPower = 0.0m;
                bool filterForExtraCores = false;
                bool filterFor4k = false;
                bool filterForQuietFans = false;
                bool filterForNVMe = false;
                bool filterForRGB = false;

                //Make non-standard adjustments to ratios and filters based on the answers
                if (priorityKeySet.Contains("priority_reliability"))
                {
                    filterForNVMe = true;
                }
                if (priorityKeySet.Contains("priority_quiet"))
                {
                    filterForQuietFans = true;
                }
                if (priorityKeySet.Contains("priority_graphics"))
                {
                    filterFor4k = true;
                }
                if (priorityKeySet.Contains("priority_multitasking"))
                {
                    filterForExtraCores = true;
                }
                if (priorityKeySet.Contains("priority_looks"))
                {
                    caseRatio += 0.2f;
                    caseFanRatio += 0.1f;
                    filterForRGB = true;
                }
                if (usageKeySet.Contains("usage_coding_ai") || workloadKeySet.Contains("workload_pro"))
                {
                    additionalPower += 50.0m;
                    powerSupplyRatio += 0.1f;
                }

                //Get the total ratio for all components
                float totalRatio = caseRatio + caseFanRatio + coolerRatio + cpuRatio + gpuRatio + memoryRatio + monitorRatio + motherboardRatio + powerSupplyRatio + storageRatio;

                //Get the price maximum and minimum for all the components
                var (caseMinPrice, caseMaxPrice) = BuildGenerationHelper.AllocateBudget(caseRatio, totalRatio, bounds[i], bounds[i + 1]);
                var (caseFanMinPrice, caseFanMaxPrice) = BuildGenerationHelper.AllocateBudget(caseFanRatio, totalRatio, bounds[i], bounds[i + 1]);
                var (coolerMinPrice, coolerMaxPrice) = BuildGenerationHelper.AllocateBudget(coolerRatio, totalRatio, bounds[i], bounds[i + 1]);
                var (cpuMinPrice, cpuMaxPrice) = BuildGenerationHelper.AllocateBudget(cpuRatio, totalRatio, bounds[i], bounds[i + 1]);
                var (gpuMinPrice, gpuMaxPrice) = BuildGenerationHelper.AllocateBudget(gpuRatio, totalRatio, bounds[i], bounds[i + 1]);
                var (memoryMinPrice, memoryMaxPrice) = BuildGenerationHelper.AllocateBudget(memoryRatio, totalRatio, bounds[i], bounds[i + 1]);
                var (monitorMinPrice, monitorMaxPrice) = BuildGenerationHelper.AllocateBudget(monitorRatio, totalRatio, bounds[i], bounds[i + 1]);
                var (motherboardMinPrice, motherboardMaxPrice) = BuildGenerationHelper.AllocateBudget(motherboardRatio, totalRatio, bounds[i], bounds[i + 1]);
                var (powerSupplyMinPrice, powerSupplyMaxPrice) = BuildGenerationHelper.AllocateBudget(powerSupplyRatio, totalRatio, bounds[i], bounds[i + 1]);
                var (storageMinPrice, storageMaxPrice) = BuildGenerationHelper.AllocateBudget(storageRatio, totalRatio, bounds[i], bounds[i + 1]);

                //Track selected components and retry state for this tier
                List<BaseComponent> components = [];
                CPUComponent? cpuComponent = null;
                MotherboardComponent? motherboardComponent = null;
                CoolerComponent? coolerComponent = null;
                MemoryComponent? memoryComponent = null;
                StorageComponent? storageComponent = null;
                GPUComponent? gpuComponent = null;
                PowerSupplyComponent? powerSupplyComponent = null;
                MonitorComponent? monitorComponent = null;

                bool buildFound = false;
                string attemptFailure = "";

                //Retry up to 3 times in case a random part hits a rare compatibility dead end
                for (int attempt = 0; attempt < 3; attempt++)
                {
                    components.Clear();

                    try
                    {
                        //Get the CPU component (modern consumer sockets, >=4 cores, excluding server and legacy budget chips)
                        var cpuBaseQuery = _db.Components
                            .OfType<CPUComponent>()
                            .Include(c => c.Prices.Where(p => p.Price > 0).OrderByDescending(p => p.FetchedAt).Take(1))
                            .AsSplitQuery()
                            .Where(c => c.Prices.Any(p => p.Price > 0))
                            .Where(c => consumerSockets.Contains(c.SocketType))
                            .Where(c => c.CoreTotal >= 4)
                            .Where(c => !c.Name.Contains("Xeon") && !c.Name.Contains("EPYC") && !c.Name.Contains("Threadripper") &&
                                !c.Name.Contains("Athlon") && !c.Name.Contains("Celeron") && !c.Name.Contains("Pentium") &&
                                !c.Name.Contains("A6-") && !c.Name.Contains("A8-") && !c.Name.Contains("A10-") && !c.Name.Contains("A12-"));

                        Func<IQueryable<CPUComponent>, IOrderedQueryable<CPUComponent>>? cpuSort =
                            (filterForExtraCores || i == 2) ? q => q.OrderByDescending(c => c.CoreTotal) : null;

                        cpuComponent = await BuildGenerationHelper.FindComponentAsync(
                            cpuBaseQuery,
                            cpuMinPrice,
                            cpuMaxPrice,
                            cpuSort
                        );

                        //Fallback to any non-server priced CPU if primary consumer pool is empty
                        if (cpuComponent == null)
                        {
                            var cpuFallbackQuery = _db.Components
                                .OfType<CPUComponent>()
                                .Include(c => c.Prices.Where(p => p.Price > 0).OrderByDescending(p => p.FetchedAt).Take(1))
                                .AsSplitQuery()
                                .Where(c => c.Prices.Any(p => p.Price > 0))
                                .Where(c => consumerSockets.Contains(c.SocketType))
                                .Where(c => !c.Name.Contains("Xeon") && !c.Name.Contains("EPYC") && !c.Name.Contains("Threadripper"));

                            cpuComponent = await BuildGenerationHelper.FindComponentAsync(
                                cpuFallbackQuery,
                                cpuMinPrice,
                                cpuMaxPrice,
                                cpuSort
                            );
                        }

                        if (cpuComponent == null)
                        {
                            attemptFailure = $"cpu failed to generate in batch {i + 1}";
                            continue;
                        }
                        components.Add(cpuComponent);

                        //Get the motherboard component (Tier 1 prefers 4 RAM slots & Wi-Fi for upgradeability)
                        var motherboardBaseQuery = _db.Components
                            .OfType<MotherboardComponent>()
                            .Include(c => c.Prices.Where(p => p.Price > 0).OrderByDescending(p => p.FetchedAt).Take(1))
                            .AsSplitQuery()
                            .Where(c => c.Prices.Any(p => p.Price > 0))
                            .Where(c => c.CompatibleComponents.Any(cc => cc.CompatibleComponentId == cpuComponent.Id));

                        Func<IQueryable<MotherboardComponent>, IOrderedQueryable<MotherboardComponent>>? moboSort = null;
                        if (filterForRGB)
                        {
                            moboSort = q => q.OrderBy(c => (c.ARGB5vHeaderAmount > 0 || c.RGB12vHeaderAmount > 0) ? 0 : 1);
                        }
                        else if (i == 1)
                        {
                            moboSort = q => q.OrderBy(c =>
                                (c.RAMSlotsAmount >= 4 ? 0 : 2) +
                                (!string.IsNullOrEmpty(c.WirelessNetworkingStandard) && c.WirelessNetworkingStandard != "None" ? 0 : 1));
                        }

                        motherboardComponent = await BuildGenerationHelper.FindComponentAsync(
                            motherboardBaseQuery,
                            motherboardMinPrice,
                            motherboardMaxPrice,
                            moboSort
                        );

                        if (motherboardComponent == null)
                        {
                            attemptFailure = $"motherboard failed to generate in batch {i + 1}";
                            continue;
                        }
                        components.Add(motherboardComponent);

                        //Get the cooler component (Tier 1 also leans toward quieter cooling)
                        var coolerBaseQuery = _db.Components
                            .OfType<CoolerComponent>()
                            .Include(c => c.Prices.Where(p => p.Price > 0).OrderByDescending(p => p.FetchedAt).Take(1))
                            .AsSplitQuery()
                            .Where(c => c.Prices.Any(p => p.Price > 0))
                            .Where(c => c.CompatibleComponents.Any(cc => cc.CompatibleComponentId == cpuComponent.Id) &&
                                c.CompatibleComponents.Any(cc => cc.CompatibleComponentId == motherboardComponent.Id));

                        coolerComponent = await BuildGenerationHelper.FindComponentAsync(
                            coolerBaseQuery,
                            coolerMinPrice,
                            coolerMaxPrice,
                            (filterForQuietFans || i == 1)
                                ? q => q.OrderBy(c => c.MinNoiseLevel > 0m ? c.MinNoiseLevel : decimal.MaxValue)
                                : null
                        );

                        if (coolerComponent == null)
                        {
                            attemptFailure = $"cooler failed to generate in batch {i + 1}";
                            continue;
                        }
                        components.Add(coolerComponent);

                        //Get the memory component
                        var memoryBaseQuery = _db.Components
                            .OfType<MemoryComponent>()
                            .Include(c => c.Prices.Where(p => p.Price > 0).OrderByDescending(p => p.FetchedAt).Take(1))
                            .AsSplitQuery()
                            .Where(c => c.Prices.Any(p => p.Price > 0))
                            .Where(c => c.CompatibleComponents.Any(cc => cc.CompatibleComponentId == motherboardComponent.Id));

                        memoryComponent = await BuildGenerationHelper.FindComponentAsync(
                            memoryBaseQuery,
                            memoryMinPrice,
                            memoryMaxPrice,
                            i == 1 ? q => q.OrderByDescending(c => c.Capacity) : null
                        );

                        if (memoryComponent == null)
                        {
                            attemptFailure = $"memory failed to generate in batch {i + 1}";
                            continue;
                        }
                        components.Add(memoryComponent);

                        //Get the storage component (require SSD/NVMe by default; fallback to any drive only if none match)
                        var storageBaseQuery = _db.Components
                            .OfType<StorageComponent>()
                            .Include(c => c.Prices.Where(p => p.Price > 0).OrderByDescending(p => p.FetchedAt).Take(1))
                            .AsSplitQuery()
                            .Where(c => c.Prices.Any(p => p.Price > 0))
                            .Where(c => c.CompatibleComponents.Any(cc => cc.CompatibleComponentId == motherboardComponent.Id));

                        var ssdStorageQuery = storageBaseQuery.Where(c => c.HasNVMe || c.DriveType == "SSD");

                        storageComponent = await BuildGenerationHelper.FindComponentAsync(
                            ssdStorageQuery,
                            storageMinPrice,
                            storageMaxPrice,
                            filterForNVMe ? q => q.OrderBy(c => c.HasNVMe ? 0 : 1) : null
                        );

                        if (storageComponent == null)
                        {
                            storageComponent = await BuildGenerationHelper.FindComponentAsync(
                                storageBaseQuery,
                                storageMinPrice,
                                storageMaxPrice,
                                null
                            );
                        }

                        if (storageComponent == null)
                        {
                            attemptFailure = $"storage failed to generate in batch {i + 1}";
                            continue;
                        }
                        components.Add(storageComponent);

                        //Get the GPU component (Tier 2 favors higher VRAM GPUs within its budget window)
                        var gpuBaseQuery = _db.Components
                            .OfType<GPUComponent>()
                            .Include(c => c.Prices.Where(p => p.Price > 0).OrderByDescending(p => p.FetchedAt).Take(1))
                            .AsSplitQuery()
                            .Where(c => c.Prices.Any(p => p.Price > 0))
                            .Where(c => c.CompatibleComponents.Any(cc => cc.CompatibleComponentId == motherboardComponent.Id));

                        gpuComponent = await BuildGenerationHelper.FindComponentAsync(
                            gpuBaseQuery,
                            gpuMinPrice,
                            gpuMaxPrice,
                            i == 2 ? q => q.OrderByDescending(c => c.VideoMemoryAmount) : null
                        );

                        if (gpuComponent == null)
                        {
                            attemptFailure = $"gpu failed to generate in batch {i + 1}";
                            continue;
                        }
                        components.Add(gpuComponent);

                        //Get the power supply component adjusting for the power usage in other components
                        var powerSupplyBaseQuery = _db.Components
                            .OfType<PowerSupplyComponent>()
                            .Include(c => c.Prices.Where(p => p.Price > 0).OrderByDescending(p => p.FetchedAt).Take(1))
                            .AsSplitQuery()
                            .Where(c => c.Prices.Any(p => p.Price > 0))
                            .Where(c => c.CompatibleComponents.Any(cc => cc.CompatibleComponentId == motherboardComponent.Id))
                            .Where(c => c.PowerOutput > gpuComponent.ThermalDesignPower + cpuComponent.ThermalDesignPower + 100.0m + additionalPower);

                        powerSupplyComponent = await BuildGenerationHelper.FindComponentAsync(
                            powerSupplyBaseQuery,
                            powerSupplyMinPrice,
                            powerSupplyMaxPrice,
                            i == 0
                                ? q => q.OrderBy(c =>
                                    c.EfficiencyRating != null && (c.EfficiencyRating.Contains("Gold") || c.EfficiencyRating.Contains("Platinum") || c.EfficiencyRating.Contains("Titanium")) ? 0 : 1)
                                : null
                        );

                        if (powerSupplyComponent == null)
                        {
                            attemptFailure = $"powerSupply failed to generate in batch {i + 1}";
                            continue;
                        }
                        components.Add(powerSupplyComponent);

                        //Get the case component
                        var caseBaseQuery = _db.Components
                            .OfType<CaseComponent>()
                            .Include(c => c.Prices.Where(p => p.Price > 0).OrderByDescending(p => p.FetchedAt).Take(1))
                            .AsSplitQuery()
                            .Where(c => c.Prices.Any(p => p.Price > 0))
                            .Where(c => c.CompatibleComponents.Any(cc => cc.CompatibleComponentId == gpuComponent.Id) &&
                                c.CompatibleComponents.Any(cc => cc.CompatibleComponentId == coolerComponent.Id) &&
                                c.CompatibleComponents.Any(cc => cc.CompatibleComponentId == motherboardComponent.Id));

                        var caseComponent = await BuildGenerationHelper.FindComponentAsync(
                            caseBaseQuery,
                            caseMinPrice,
                            caseMaxPrice,
                            null
                        );

                        if (caseComponent == null)
                        {
                            attemptFailure = $"case failed to generate in batch {i + 1}";
                            continue;
                        }
                        components.Add(caseComponent);

                        //Get the case fan component
                        var caseFanBaseQuery = _db.Components
                            .OfType<CaseFanComponent>()
                            .Include(c => c.Prices.Where(p => p.Price > 0).OrderByDescending(p => p.FetchedAt).Take(1))
                            .AsSplitQuery()
                            .Where(c => c.Prices.Any(p => p.Price > 0))
                            .Where(c => c.CompatibleComponents.Any(cc => cc.CompatibleComponentId == caseComponent.Id));

                        var caseFanComponent = await BuildGenerationHelper.FindComponentAsync(
                            caseFanBaseQuery,
                            caseFanMinPrice,
                            caseFanMaxPrice,
                            filterForQuietFans ? q => q.OrderBy(c => c.MinNoiseLevel > 0m ? c.MinNoiseLevel : decimal.MaxValue) : null
                        );

                        if (caseFanComponent == null)
                        {
                            attemptFailure = $"caseFan failed to generate in batch {i + 1}";
                            continue;
                        }
                        components.Add(caseFanComponent);

                        //Get the monitor component (require >=1080p and >=21.5" by default; fallback if none match)
                        var monitorBaseQuery = _db.Components
                            .OfType<MonitorComponent>()
                            .Include(c => c.Prices.Where(p => p.Price > 0).OrderByDescending(p => p.FetchedAt).Take(1))
                            .AsSplitQuery()
                            .Where(c => c.Prices.Any(p => p.Price > 0))
                            .Where(c => c.CompatibleComponents.Any(cc => cc.CompatibleComponentId == gpuComponent.Id));

                        var modernMonitorQuery = monitorBaseQuery
                            .Where(c => c.VerticalResolution >= 1080 && c.ScreenSize >= 21.5m);

                        Func<IQueryable<MonitorComponent>, IOrderedQueryable<MonitorComponent>>? monitorSort = null;
                        if (filterFor4k)
                        {
                            monitorSort = q => q.OrderBy(c => c.VerticalResolution >= 2160 ? 0 : (c.VerticalResolution >= 1440 ? 1 : 2));
                        }
                        else if (i == 2)
                        {
                            monitorSort = q => q.OrderByDescending(c => c.VerticalResolution + c.MaxRefreshRate * 5m);
                        }

                        monitorComponent = await BuildGenerationHelper.FindComponentAsync(
                            modernMonitorQuery,
                            monitorMinPrice,
                            monitorMaxPrice,
                            monitorSort
                        );

                        if (monitorComponent == null)
                        {
                            monitorComponent = await BuildGenerationHelper.FindComponentAsync(
                                monitorBaseQuery,
                                monitorMinPrice,
                                monitorMaxPrice,
                                monitorSort
                            );
                        }

                        if (monitorComponent == null)
                        {
                            attemptFailure = $"monitor failed to generate in batch {i + 1}";
                            continue;
                        }
                        components.Add(monitorComponent);

                        buildFound = true;
                        break;
                    }
                    catch (Exception ex)
                    {
                        await _logger.LogAsync(
                            currentUserId,
                            "POST",
                            "Build",
                            ip,
                            Guid.Empty,
                            PrivacyLevel.ERROR,
                            $"Component Query Exception: {ex.Message} - {ex.InnerException?.Message}"
                        );
                        throw; //Re-throw to trigger proper error response
                    }
                }

                if (!buildFound || cpuComponent == null || motherboardComponent == null || coolerComponent == null ||
                    memoryComponent == null || storageComponent == null || gpuComponent == null ||
                    powerSupplyComponent == null || monitorComponent == null)
                {
                    failed = true;
                    failureDescription = attemptFailure;
                    break;
                }

                //Queue all components to be saved once generation succeeds
                foreach (BaseComponent component in components)
                {
                    pendingBuildComponents.Add(new BuildComponent
                    {
                        BuildId = build.Id,
                        ComponentId = component.Id,
                        Quantity = 1
                    });
                }

                //Calculate total estimated price and key part prices in PLN
                static decimal LatestPrice(BaseComponent comp) =>
                    comp.Prices.Where(p => p.Price > 0).OrderByDescending(p => p.FetchedAt).Select(p => p.Price).FirstOrDefault();

                var totalPrice = components.Sum(LatestPrice);

                completedBuilds.Add((
                    build,
                    totalPrice,
                    LatestPrice(cpuComponent),
                    LatestPrice(gpuComponent),
                    cpuComponent,
                    motherboardComponent,
                    coolerComponent,
                    memoryComponent,
                    storageComponent,
                    gpuComponent,
                    powerSupplyComponent,
                    monitorComponent,
                    filterForQuietFans,
                    filterForRGB
                ));
            }

            //Sort the 3 builds by actual price so Budget <= Balanced <= Performance is always guaranteed,
            //then build distinct, spec-accurate highlights for each card
            if (!failed && completedBuilds.Count == 3)
            {
                completedBuilds = [.. completedBuilds.OrderBy(b => b.TotalPrice)];

                static decimal NormalizeVramGb(decimal raw) => raw > 512m ? raw / 1024m : raw;
                static decimal NormalizeRamGb(decimal raw) => raw > 1000000000m ? raw / 1000000000m : (raw > 512m ? raw / 1024m : raw);
                static decimal NormalizeStorageGb(decimal raw) => (raw > 0m && raw <= 32m) ? raw * 1000m : (raw > 50000m ? raw / 1024m : raw);

                //Compute comparative scores across the 3 builds
                var gpuScores = completedBuilds.Select(b => NormalizeVramGb(b.Gpu.VideoMemoryAmount) * 100m + b.GpuPrice).ToList();
                var cpuScores = completedBuilds.Select(b => b.Cpu.CoreTotal * 200m + b.CpuPrice).ToList();
                var displayScores = completedBuilds.Select(b => b.Monitor.VerticalResolution + b.Monitor.MaxRefreshRate * 5m + b.Monitor.ScreenSize * 20m).ToList();

                int strongestGpuRank = gpuScores.Max() > gpuScores.Min() ? gpuScores.IndexOf(gpuScores.Max()) : -1;
                int strongestCpuRank = cpuScores.Max() > cpuScores.Min() ? cpuScores.IndexOf(cpuScores.Max()) : -1;
                int bestDisplayRank = displayScores.Max() > displayScores.Min() ? displayScores.IndexOf(displayScores.Max()) : -1;

                //Track used highlights across the 3 builds to avoid repeating identical bullet lists
                HashSet<string> usedAcrossBuilds = new(StringComparer.OrdinalIgnoreCase);

                for (int rank = 0; rank < completedBuilds.Count; rank++)
                {
                    var item = completedBuilds[rank];
                    item.Build.Name = tierNames[rank];
                    item.Build.DatabaseEntryAt = generationTime.AddMilliseconds(rank);
                    item.Build.LastEditedAt = generationTime.AddMilliseconds(rank);

                    var vramGb = NormalizeVramGb(item.Gpu.VideoMemoryAmount);
                    var ramGb = NormalizeRamGb(item.Memory.Capacity);
                    var storageGb = NormalizeStorageGb(item.Storage.Capacity);

                    bool hasWifi = !string.IsNullOrWhiteSpace(item.Motherboard.WirelessNetworkingStandard) &&
                        !item.Motherboard.WirelessNetworkingStandard.Equals("None", StringComparison.OrdinalIgnoreCase) &&
                        !item.Motherboard.WirelessNetworkingStandard.Equals("N/A", StringComparison.OrdinalIgnoreCase);
                    bool isDdr5 = (item.Memory.RAMType ?? "").Contains("DDR5", StringComparison.OrdinalIgnoreCase) ||
                        (item.Motherboard.RAMType ?? "").Contains("DDR5", StringComparison.OrdinalIgnoreCase);
                    bool isHighEfficiencyPsu = (item.PowerSupply.EfficiencyRating ?? "").Contains("Gold", StringComparison.OrdinalIgnoreCase) ||
                        (item.PowerSupply.EfficiencyRating ?? "").Contains("Platinum", StringComparison.OrdinalIgnoreCase) ||
                        (item.PowerSupply.EfficiencyRating ?? "").Contains("Titanium", StringComparison.OrdinalIgnoreCase);
                    bool hasUpgradeHeadroom = item.Motherboard.RAMSlotsAmount >= 4 &&
                        item.PowerSupply.PowerOutput >= item.Gpu.ThermalDesignPower + item.Cpu.ThermalDesignPower + 220m;
                    bool isQuietCooling = item.FilterForQuietFans ||
                        (item.Cooler.MinNoiseLevel.HasValue && item.Cooler.MinNoiseLevel.Value > 0m && item.Cooler.MinNoiseLevel.Value <= 25m);
                    bool isWideIpsOrOled = item.Monitor.ScreenSize >= 27m &&
                        ((item.Monitor.PanelType ?? "").Contains("IPS", StringComparison.OrdinalIgnoreCase) ||
                         (item.Monitor.PanelType ?? "").Contains("OLED", StringComparison.OrdinalIgnoreCase));
                    bool hasRgb = item.FilterForRGB &&
                        (item.Motherboard.ARGB5vHeaderAmount > 0 || item.Motherboard.RGB12vHeaderAmount > 0 || item.Memory.HaveRGB);

                    //Build a prioritized candidate list tailored to this build's rank and true specs
                    List<string> candidates = [];

                    void AddCandidate(bool condition, string key)
                    {
                        if (condition && !candidates.Contains(key))
                            candidates.Add(key);
                    }

                    //Lead with comparative strengths unique to this option
                    AddCandidate(rank == 0, "lowest_cost_option");
                    AddCandidate(rank == strongestGpuRank, "strongest_graphics");
                    AddCandidate(rank == strongestCpuRank, "strongest_processor");
                    AddCandidate(rank == bestDisplayRank, "best_display_option");

                    //Order hardware strengths by tier emphasis
                    if (rank == 0)
                    {
                        AddCandidate(isHighEfficiencyPsu, "high_efficiency_psu");
                        AddCandidate(item.Storage.HasNVMe, "nvme_storage");
                        AddCandidate(!item.Storage.HasNVMe && string.Equals(item.Storage.DriveType, "SSD", StringComparison.OrdinalIgnoreCase), "fast_ssd");
                        AddCandidate(hasWifi, "wifi_ready");
                        AddCandidate(ramGb >= 32m, "large_ram");
                        AddCandidate(ramGb >= 16m && ramGb < 32m, "solid_ram");
                        AddCandidate(vramGb >= 12m, "high_vram_gpu");
                        AddCandidate(vramGb >= 8m && vramGb < 12m, "capable_gpu");
                        AddCandidate(item.Cpu.CoreTotal >= 8, "multi_core_cpu");
                        AddCandidate(storageGb >= 1900m, "large_storage");
                        AddCandidate(isQuietCooling, "quiet_cooling");
                        AddCandidate(item.Monitor.MaxRefreshRate >= 120m, "high_refresh_monitor");
                        AddCandidate(item.Monitor.VerticalResolution >= 1440, "high_res_monitor");
                        AddCandidate(isDdr5, "ddr5_platform");
                        AddCandidate(hasUpgradeHeadroom, "upgrade_headroom");
                        AddCandidate(hasRgb, "rgb_aesthetics");
                    }
                    else if (rank == 1)
                    {
                        AddCandidate(hasUpgradeHeadroom, "upgrade_headroom");
                        AddCandidate(isDdr5, "ddr5_platform");
                        AddCandidate(hasWifi, "wifi_ready");
                        AddCandidate(isQuietCooling, "quiet_cooling");
                        AddCandidate(ramGb >= 32m, "large_ram");
                        AddCandidate(isWideIpsOrOled, "wide_ips_oled_display");
                        AddCandidate(item.Cooler.IsWaterCooled, "liquid_cooling");
                        AddCandidate(item.Storage.HasNVMe, "nvme_storage");
                        AddCandidate(storageGb >= 1900m, "large_storage");
                        AddCandidate(isHighEfficiencyPsu, "high_efficiency_psu");
                        AddCandidate(item.Cpu.CoreTotal >= 8, "multi_core_cpu");
                        AddCandidate(vramGb >= 12m, "high_vram_gpu");
                        AddCandidate(vramGb >= 8m && vramGb < 12m, "capable_gpu");
                        AddCandidate(item.Monitor.VerticalResolution >= 1440, "high_res_monitor");
                        AddCandidate(item.Monitor.MaxRefreshRate >= 120m, "high_refresh_monitor");
                        AddCandidate(ramGb >= 16m && ramGb < 32m, "solid_ram");
                        AddCandidate(string.Equals(item.Storage.DriveType, "SSD", StringComparison.OrdinalIgnoreCase), "fast_ssd");
                        AddCandidate(hasRgb, "rgb_aesthetics");
                    }
                    else
                    {
                        AddCandidate(vramGb >= 12m, "high_vram_gpu");
                        AddCandidate(item.Cpu.CoreTotal >= 8, "multi_core_cpu");
                        AddCandidate(isWideIpsOrOled, "wide_ips_oled_display");
                        AddCandidate(item.Monitor.VerticalResolution >= 1440, "high_res_monitor");
                        AddCandidate(item.Monitor.MaxRefreshRate >= 120m, "high_refresh_monitor");
                        AddCandidate(item.Cooler.IsWaterCooled, "liquid_cooling");
                        AddCandidate(storageGb >= 1900m, "large_storage");
                        AddCandidate(item.Storage.HasNVMe, "nvme_storage");
                        AddCandidate(isDdr5, "ddr5_platform");
                        AddCandidate(ramGb >= 32m, "large_ram");
                        AddCandidate(isHighEfficiencyPsu, "high_efficiency_psu");
                        AddCandidate(hasUpgradeHeadroom, "upgrade_headroom");
                        AddCandidate(hasWifi, "wifi_ready");
                        AddCandidate(isQuietCooling, "quiet_cooling");
                        AddCandidate(vramGb >= 8m && vramGb < 12m, "capable_gpu");
                        AddCandidate(ramGb >= 16m && ramGb < 32m, "solid_ram");
                        AddCandidate(string.Equals(item.Storage.DriveType, "SSD", StringComparison.OrdinalIgnoreCase), "fast_ssd");
                        AddCandidate(hasRgb, "rgb_aesthetics");
                    }

                    //Pick up to 4 highlights: first select unused highlights to keep cards distinct,
                    //then backfill with remaining valid highlights if fewer than 4 are unique
                    List<string> selectedHighlights = [];
                    foreach (var key in candidates)
                    {
                        if (selectedHighlights.Count >= 4)
                            break;
                        if (!usedAcrossBuilds.Contains(key))
                        {
                            selectedHighlights.Add(key);
                            usedAcrossBuilds.Add(key);
                        }
                    }
                    foreach (var key in candidates)
                    {
                        if (selectedHighlights.Count >= 4)
                            break;
                        if (!selectedHighlights.Contains(key))
                            selectedHighlights.Add(key);
                    }

                    //Store structured JSON summary for localized frontend display
                    var summaryPayload = new
                    {
                        v = 1,
                        tier = tierKeys[rank],
                        pricePln = Math.Round(item.TotalPrice, 0),
                        usages = usageKeys,
                        workload = workloadKeys.FirstOrDefault(),
                        priorities = priorityKeys,
                        highlights = selectedHighlights
                    };

                    item.Build.Description = JsonSerializer.Serialize(summaryPayload);
                }
            }

            //Check if generation failed
            if (failed)
            {
                //Log failure
                await _logger.LogAsync(
                    currentUserId,
                    "POST",
                    "Build",
                    ip,
                    Guid.Empty,
                    PrivacyLevel.WARNING,
                    $"Operation Failed - No Components Found That Fit The Selected Quiz Answers - {failureDescription}"
                );

                //Remove the generated builds from the database
                _db.Builds.RemoveRange(generatedBuilds);

                //Save changes to the database
                await _db.SaveChangesAsync();

                //Return proper error response
                return BadRequest(new { message = "No components found that fit the criteria!" });
            }

            //Attach all generated components now that all 3 builds succeeded
            _db.BuildComponents.AddRange(pendingBuildComponents);

            //Save changes to the database
            await _db.SaveChangesAsync();

            //Log the generation
            await _logger.LogAsync(
                currentUserId,
                "POST",
                "Build",
                ip,
                Guid.Empty,
                PrivacyLevel.INFORMATION,
                "Successful Operation - New Build Created"
            );

            //Publish RabbitMQ event
            await _publisher.PublishAsync("build.generated", new
            {
                buildIds = generatedBuilds.Select(b => b.Id),
                createdBy = currentUserId
            });

            //Return success response
            return Ok(new { build = "Builds generated successfully!" });
        }
    }
}
