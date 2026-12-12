using System.ComponentModel.DataAnnotations;

namespace CodeStyleWebApi.Models
{
    public sealed class CreateEmployeeRequest
    {
        [Required]
        [StringLength(100, MinimumLength = 1)]
        public required string Name { get; init; }

        [Required]
        [StringLength(100, MinimumLength = 1)]
        public required string Department { get; init; }
    }
}
