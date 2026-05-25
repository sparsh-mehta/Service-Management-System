using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using Microsoft.Owin;
using ServiceManagementSystem.Models;

namespace ServiceManagementSystem.Controllers
{
    public static class Helpers
    {
        public const long AdminUserRoleId = 2;

        public const long DefaultRoleId = 4; // Time Entry User
        public const long DefaultOrgTypeId = 2; // IIS

        private static void AssignSessionValues(Employee loggedInUser)
        {
            if (loggedInUser != null)
            {
                if (HttpContext.Current.Session["UserName"] == null)
                { 
                    HttpContext.Current.Session.Add("UserName", $"{loggedInUser.firstname} {loggedInUser.lastname}");
                }
                if (HttpContext.Current.Session["UserRoleId"] == null)
                { 
                    HttpContext.Current.Session.Add("UserRoleId", loggedInUser.roleId);
                } 
            }
        }

        internal static Employee GetLoggedInUser(string email)
        { 
            var employeeRepository = new EmployeeRepository();
            var loggedInUser = employeeRepository.Find(email);
            return loggedInUser; 
        }
        internal static Employee GetLoggedInUser(IOwinContext owinContext, out bool hasAdminRole)
        {
            var email = owinContext.Authentication.User.Claims.FirstOrDefault(c => c.Type == System.IdentityModel.Claims.ClaimTypes.Email)?.Value;
            if (string.IsNullOrEmpty(email)) {
                email = owinContext.Authentication.User.Claims.FirstOrDefault(c => c.Type == System.IdentityModel.Claims.ClaimTypes.Name)?.Value;
            }
            var loggedInUser=GetLoggedInUser(email);
            hasAdminRole = loggedInUser?.roleId <= AdminUserRoleId;
            AssignSessionValues(loggedInUser);
            return loggedInUser; 
        }
    }
}
