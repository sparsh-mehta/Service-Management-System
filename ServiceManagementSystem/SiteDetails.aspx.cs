using ServiceManagementSystem.Models;
using System;
using System.Data.Entity;
using System.Globalization;
using System.Linq;
using System.Web.UI;

namespace ServiceManagementSystem
{
    public partial class SiteDetails : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadSiteDetails();
            }
        }

        private void LoadSiteDetails()
        {
            int siteId = GetQueryInt("siteId");
            if (siteId <= 0)
            {
                DisablePage("Open site details from Manage Sites, or include a siteId in the URL.");
                return;
            }

            try
            {
                using (var entities = new ServiceManagementSystemEntities())
                {
                    Site site = entities.Sites
                        .Include(s => s.Jurisdiction)
                        .Include(s => s.SiteType)
                        .Include(s => s.SiteOwner)
                        .FirstOrDefault(s => s.id == siteId);

                    if (site == null)
                    {
                        DisablePage("The selected site could not be found.");
                        return;
                    }

                    hfSiteId.Value = site.id.ToString(CultureInfo.InvariantCulture);
                    litSiteName.Text = site.name;
                    litSiteSubtitle.Text = "Site details, projects, SLA notes, and PM information.";
                    litJurisdiction.Text = site.Jurisdiction != null ? site.Jurisdiction.name : string.Empty;
                    litSiteType.Text = site.SiteType != null ? site.SiteType.name : string.Empty;
                    litSiteOwner.Text = site.SiteOwner != null ? site.SiteOwner.name : string.Empty;
                    litGps.Text = string.IsNullOrWhiteSpace(site.gpsCoordinates) ? "Not provided" : site.gpsCoordinates;
                    lnkAddProject.NavigateUrl = $"~/AddEditSiteProject.aspx?siteId={site.id}";
                    lnkAddProjectInline.NavigateUrl = lnkAddProject.NavigateUrl;

                    BindProjects(entities, site.id);
                    BindSlaNotes(entities, site.id);
                    BindPmSchedule(entities, site.id);
                    BindPmEvents(entities, site.id);
                }
            }
            catch (Exception ex)
            {
                DisablePage("Site details could not be loaded: " + ex.GetBaseException().Message);
            }
        }

        private void BindProjects(ServiceManagementSystemEntities entities, int siteId)
        {
            var projects = entities.SiteProjects
                .Include(p => p.SiteContracts)
                .Where(p => p.siteId == siteId)
                .OrderBy(p => p.projectName)
                .Select(p => new
                {
                    Id = p.id,
                    ProjectCode = p.projectCode,
                    ProjectName = p.projectName,
                    ServiceHandoffDate = p.serviceHandoffDate,
                    WarrantyEndDate = p.warrantyEndDate,
                    PmInterval = p.pmInterval,
                    ContractCount = p.SiteContracts.Count()
                })
                .ToList()
                .Select(p => new
                {
                    p.Id,
                    p.ProjectCode,
                    p.ProjectName,
                    ServiceHandoffDate = FormatDate(p.ServiceHandoffDate),
                    WarrantyEndDate = FormatDate(p.WarrantyEndDate),
                    PmInterval = p.PmInterval.HasValue ? p.PmInterval.Value + " months" : string.Empty,
                    p.ContractCount
                })
                .ToList();

            gvProjects.DataSource = projects;
            gvProjects.DataBind();
        }

        private void BindSlaNotes(ServiceManagementSystemEntities entities, int siteId)
        {
            var notes = entities.SiteSLANotes
                .Where(n => n.siteId == siteId)
                .OrderBy(n => n.id)
                .ToList();

            rptSlaNotes.DataSource = notes;
            rptSlaNotes.DataBind();
            pnlNoSlaNotes.Visible = notes.Count == 0;
        }

        private void BindPmSchedule(ServiceManagementSystemEntities entities, int siteId)
        {
            var schedules = entities.SitePMSchedules
                .Where(s => s.siteId == siteId)
                .OrderByDescending(s => s.year)
                .Select(s => new
                {
                    Year = s.year,
                    FirstPMMonth = s.firstPMMonth,
                    SecondPMMonth = s.secondPMMonth
                })
                .ToList()
                .Select(s => new
                {
                    s.Year,
                    FirstPMMonth = FormatMonth(s.FirstPMMonth),
                    SecondPMMonth = FormatMonth(s.SecondPMMonth)
                })
                .ToList();

            gvPmSchedule.DataSource = schedules;
            gvPmSchedule.DataBind();
        }

        private void BindPmEvents(ServiceManagementSystemEntities entities, int siteId)
        {
            var events = entities.SitePMEvents
                .Where(e => e.siteId == siteId)
                .OrderByDescending(e => e.pmDate)
                .Select(e => new
                {
                    e.pmDate,
                    e.pmCompleted,
                    e.reasonPMMissed
                })
                .ToList()
                .Select(e => new
                {
                    PmDate = FormatDate(e.pmDate),
                    Completed = e.pmCompleted.HasValue ? (e.pmCompleted.Value ? "Yes" : "No") : string.Empty,
                    ReasonPMMissed = e.reasonPMMissed
                })
                .ToList();

            gvPmEvents.DataSource = events;
            gvPmEvents.DataBind();
        }

        private void DisablePage(string message)
        {
            pnlSite.Visible = false;
            lnkAddProject.Visible = false;
            lblMessage.CssClass = "alert alert-danger d-block";
            lblMessage.Text = message;
        }

        private int GetQueryInt(string key)
        {
            int value;
            return int.TryParse(Request.QueryString[key], NumberStyles.Integer, CultureInfo.InvariantCulture, out value)
                ? value
                : 0;
        }

        private static string FormatDate(DateTime? value)
        {
            return value.HasValue ? value.Value.ToString("d", CultureInfo.CurrentCulture) : string.Empty;
        }

        private static string FormatMonth(byte? month)
        {
            if (!month.HasValue)
            {
                return string.Empty;
            }

            if (month.Value < 1 || month.Value > 12)
            {
                return month.Value.ToString(CultureInfo.InvariantCulture);
            }

            return CultureInfo.CurrentCulture.DateTimeFormat.GetMonthName(month.Value);
        }
    }
}
