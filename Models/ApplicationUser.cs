using Microsoft.AspNetCore.Identity;

namespace POOII_ES_ESCOBEDO.Models;

public class ApplicationUser : IdentityUser
{
    public string? FullName { get; set; }
}
