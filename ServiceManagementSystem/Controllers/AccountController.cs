using Microsoft.Owin.Security;
using Microsoft.Owin.Security.Cookies;
using Microsoft.Owin.Security.OpenIdConnect;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Policy;
using System.Web;
using System.Web.ModelBinding;
using System.Web.Mvc;
using System.Web.Security;
using static System.Collections.Specialized.BitVector32;
using ServiceManagementSystem.Models;

namespace ServiceManagementSystem.Controllers
{
    public class AccountController : Controller
    {
        [AllowAnonymous]
        public void SignIn()
        {
            // Send an OpenID Connect sign-in request.
            if (!Request.IsAuthenticated)
            {
                HttpContext.GetOwinContext().Authentication.Challenge(new AuthenticationProperties { RedirectUri = "/" },
                    OpenIdConnectAuthenticationDefaults.AuthenticationType);

            }
        }

        [HttpGet]
        [AllowAnonymous]
        public ActionResult Login()
        {
            return View();
        }

        [HttpPost]
        [AllowAnonymous]
        public ActionResult Login(LoginCreds creds)
        {
            if (ModelState.IsValid)
            {
                var employee = Helpers.GetLoggedInUser(creds.Username);
                if (employee != null)
                {
                    // TODO: This is just a Proof of concept for forms authentication - Need to validate Password

                    //var identity = new ClaimsIdentity(DefaultAuthenticationTypes.ApplicationCookie);
                    //identity.AddClaim(new Claim(ClaimTypes.Name, creds.Username));
                    //identity.AddClaim(new Claim(ClaimTypes.Role, "User")); 
                    //identity.AddClaim(new Claim(ClaimTypes.Email, creds.Username)); 

                    //var context = Request.GetOwinContext();
                    //context.Authentication.SignIn(new AuthenticationProperties { IsPersistent = true }, identity);
                    // FormsAuthentication.SetAuthCookie(creds.Username, true);

                    var authTicket = new FormsAuthenticationTicket(creds.Username, true, 20);
                    string encryptedTicket = FormsAuthentication.Encrypt(authTicket);
                    var authCookie = new HttpCookie(FormsAuthentication.FormsCookieName, encryptedTicket);
                    Response.Cookies.Add(authCookie);

                    Response.Redirect("~/Home/Index");

                    // return RedirectToAction("Index", "Home");
                }
            }
            return View();
        }

        public void SignOut()
        {

            Session.Add("UserName", "");
            Session.Add("UserRoleId", 0);

            // When a user clicks on SignOut, we can handle Forms Authentication Sign out or SSO sign out in the same method

            // 1. SignOut for Forms Authentication
            if (Request.Cookies[FormsAuthentication.FormsCookieName] != null)
            {
                FormsAuthentication.SignOut();
                Response.Redirect("~/Account/Login");
                return;
            }


            // 2. Sign out for SSO -
            // This will redirect to the SSO provider and ask the user to choose the appropriate email to be logged out from the application.
            // Then it will redirect to a SignOut Page.
            string callbackUrl = Url.Action("SignOutCallback", "Account", routeValues: null, protocol: Request.Url.Scheme);

            HttpContext.GetOwinContext().Authentication.SignOut(
                new AuthenticationProperties { RedirectUri = callbackUrl },
                OpenIdConnectAuthenticationDefaults.AuthenticationType, CookieAuthenticationDefaults.AuthenticationType);
        }

        public ActionResult SignOutCallback()
        {
            // This method is called in SignOut method above and is used to send user to page that acknowledges their signing out.

            if (Request.Cookies[FormsAuthentication.FormsCookieName] != null)
            {
                FormsAuthentication.SignOut();
                return RedirectToAction("Login", "Account");

            }

            if (Request.IsAuthenticated)
            {

                // Redirect to home page if the user is authenticated.
                return RedirectToAction("Index", "Home");
            }
            return View();
        }
    }
}