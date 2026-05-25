using Microsoft.Owin.Extensions;
using Microsoft.Owin.Security;
using Microsoft.Owin.Security.Cookies;
using Microsoft.Owin.Security.OpenIdConnect;
using Owin;
using ServiceManagementSystem.Models;
using System;
using System.Configuration;
using System.Linq;
using System.Net;
using System.Security.Claims;

namespace ServiceManagementSystem
{
    public partial class Startup
    {
        private static string clientId = ConfigurationManager.AppSettings["ida:ClientId"];
        private static string aadInstance = EnsureTrailingSlash(ConfigurationManager.AppSettings["ida:AADInstance"]);
        private static string tenantId = ConfigurationManager.AppSettings["ida:TenantId"];
        private static string postLogoutRedirectUri = ConfigurationManager.AppSettings["ida:PostLogoutRedirectUri"];

        string authority = aadInstance + tenantId + "/v2.0";

        public void ConfigureAuth(IAppBuilder app)
        {
            ServicePointManager.Expect100Continue = true;
            ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls13 | SecurityProtocolType.Tls
                                                   | SecurityProtocolType.Tls11
                                                   | SecurityProtocolType.Tls12
                                                   | SecurityProtocolType.Ssl3;

            app.SetDefaultSignInAsAuthenticationType(CookieAuthenticationDefaults.AuthenticationType);

            app.UseCookieAuthentication(new CookieAuthenticationOptions());

            app.UseOpenIdConnectAuthentication(
                new OpenIdConnectAuthenticationOptions
                {
                    ClientId = clientId,
                    Authority = authority,
                    PostLogoutRedirectUri = postLogoutRedirectUri,

                    Notifications = new OpenIdConnectAuthenticationNotifications()
                    {
                        AuthenticationFailed = (context) =>
                        {
                            return System.Threading.Tasks.Task.FromResult(0);
                        },
                        SecurityTokenValidated = (context) =>
                        {
                            // We are here because our user has been validated against azure AD using SSO
                            // We can now get information about the validated users. The information we receive will depend on the claims we have configured in Entra ID (portal.azure.com).

                            string user_name = context.AuthenticationTicket.Identity.FindFirst("preferred_username").Value;
                            var upn = context.AuthenticationTicket.Identity.Claims.Where(c => c.Type == ClaimTypes.Upn).FirstOrDefault()?.Value;
                            var emailaddress = context.AuthenticationTicket.Identity.Claims.Where(c => c.Type == ClaimTypes.Email).FirstOrDefault()?.Value;
                            var givenName = context.AuthenticationTicket.Identity.Claims.Where(c => c.Type == ClaimTypes.GivenName).FirstOrDefault()?.Value;
                            var surname = context.AuthenticationTicket.Identity.Claims.Where(c => c.Type == ClaimTypes.Surname).FirstOrDefault()?.Value;
                            var onprem_sid = context.AuthenticationTicket.Identity.Claims.Where(c => c.Type == "onprem_sid").FirstOrDefault()?.Value;
                            var ipaddress = context.AuthenticationTicket.Identity.Claims.Where(c => c.Type == "ipaddr").FirstOrDefault()?.Value;
                            var name = context.AuthenticationTicket.Identity.Claims.Where(c => c.Type == "name").FirstOrDefault()?.Value;
                            var supervisor = context.AuthenticationTicket.Identity.Claims.Where(c => c.Type == "manager").FirstOrDefault()?.Value;

                            // Check if we can find the user with the email.
                            // Business Decision: We are treating email address as our login name and expecting it to be unique. 
                            //var loggedInUser = Controllers.Helpers.GetLoggedInUser(emailaddress);
                            //if (null == loggedInUser)
                            //{
                            //    // Since we have a validated user who was not present in our database we can choose to automatically add them to the database.  
                            //    using (var entities = new ServiceManagementSystemEntities())
                            //    {
                            //        //Insert this validated user
                            //        Employee employee = new Employee
                            //        {
                            //            firstname = givenName,
                            //            lastname = surname,
                            //            email = emailaddress,
                            //            disable = false,
                            //            roleId = Controllers.Helpers.DefaultRoleId,
                            //        };
                            //        entities.Employees.Add(employee);
                            //        entities.SaveChanges();
                            //    }
                            //}
                            return System.Threading.Tasks.Task.FromResult(0);
                        }

                    }
                });

            // This makes any middleware defined above this line run before the Authorization rule is applied in web.config
            app.UseStageMarker(PipelineStage.Authenticate);
        }

        private static string EnsureTrailingSlash(string value)
        {
            if (value == null)
            {
                value = string.Empty;
            }

            if (!value.EndsWith("/", StringComparison.Ordinal))
            {
                return value + "/";
            }

            return value;
        }
    }
}
