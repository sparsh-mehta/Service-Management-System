using ServiceManagementSystem.Models;
using System;
using System.Linq;
using System.Web.UI;

namespace ServiceManagementSystem
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboardCounts();
            }
        }

        private void LoadDashboardCounts()
        {
            try
            {
                using (var entities = new ServiceManagementSystemEntities())
                {
                    litSiteCount.Text = entities.Sites.Count().ToString();
                    litProjectCount.Text = entities.SiteProjects.Count().ToString();
                    litContractCount.Text = entities.SiteContracts.Count().ToString();
                }
            }
            catch (Exception ex)
            {
                lblMessage.CssClass = "alert alert-warning d-block";
                lblMessage.Text = "Dashboard counts are unavailable: " + ex.GetBaseException().Message;
            }
        }
    }
}
