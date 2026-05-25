using System.ComponentModel.DataAnnotations;

namespace ServiceManagementSystem.Models
{
    public class LoginCreds
    {
        [Required(ErrorMessage = "Please provide username", AllowEmptyStrings = false)]
        public string Username { get; set; }

        [Required(ErrorMessage = "Please provide password", AllowEmptyStrings = false)]
        [DataType(DataType.Password)]
        public string Password { get; set; }
    }
}