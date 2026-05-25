using ServiceManagementSystem.Models;
using System;
using System.Data.Entity;
using System.Linq;
using System.Web.UI;

namespace ServiceManagementSystem
{
    public partial class ManageSites : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                txtSearch.Text = Request.QueryString["q"] ?? string.Empty;
                BindSites();
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindSites();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtSearch.Text = string.Empty;
            BindSites();
        }

        private void BindSites()
        {
            try
            {
                string search = (txtSearch.Text ?? string.Empty).Trim();

                using (var entities = new ServiceManagementSystemEntities())
                {
                    IQueryable<Site> query = entities.Sites
                        .Include(s => s.Jurisdiction)
                        .Include(s => s.SiteType)
                        .Include(s => s.SiteOwner)
                        .Include(s => s.SiteProjects);

                    if (!string.IsNullOrWhiteSpace(search))
                    {
                        query = query.Where(s =>
                            s.name.Contains(search)
                            || s.gpsCoordinates.Contains(search)
                            || s.Jurisdiction.name.Contains(search)
                            || s.SiteType.name.Contains(search)
                            || s.SiteOwner.name.Contains(search));
                    }

                    var sites = query
                        .OrderBy(s => s.name)
                        .Select(s => new
                        {
                            Id = s.id,
                            Name = s.name,
                            Jurisdiction = s.Jurisdiction.name,
                            SiteType = s.SiteType.name,
                            SiteOwner = s.SiteOwner.name,
                            GpsCoordinates = s.gpsCoordinates,
                            ProjectCount = s.SiteProjects.Count()
                        })
                        .ToList();

                    gvSites.DataSource = sites;
                    gvSites.DataBind();
                }
            }
            catch (Exception ex)
            {
                gvSites.DataSource = null;
                gvSites.DataBind();
                lblMessage.CssClass = "alert alert-danger d-block";
                lblMessage.Text = "Sites could not be loaded: " + ex.GetBaseException().Message;
            }
        }
    }
}
