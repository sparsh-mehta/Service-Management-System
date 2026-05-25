using ServiceManagementSystem.Models;
using System;
using System.Data.Entity;
using System.Globalization;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ServiceManagementSystem
{
    public partial class AddEditSiteProject : System.Web.UI.Page
    {
        private const string DateFormat = "yyyy-MM-dd";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadProjectPage();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            int siteId = GetHiddenInt(hfSiteId);
            if (siteId <= 0)
            {
                ShowError("A site is required before a project can be saved.");
                return;
            }

            using (var entities = new ServiceManagementSystemEntities())
            {
                int projectId = GetHiddenInt(hfProjectId);
                SiteProject project;

                if (projectId > 0)
                {
                    project = entities.SiteProjects.FirstOrDefault(p => p.id == projectId);
                    if (project == null)
                    {
                        ShowError("The selected project could not be found.");
                        return;
                    }
                }
                else
                {
                    project = new SiteProject();
                    project.siteId = siteId;
                    entities.SiteProjects.Add(project);
                }

                project.projectCode = NullIfWhiteSpace(txtProjectCode.Text);
                project.projectName = NullIfWhiteSpace(txtProjectName.Text);
                project.serviceHandoffDate = ParseNullableDate(txtServiceHandoffDate.Text);
                project.warrantyDocument = NullIfWhiteSpace(txtWarrantyDocument.Text);
                project.warrantyStartDate = ParseNullableDate(txtWarrantyStartDate.Text);
                project.warrantyEndDate = ParseNullableDate(txtWarrantyEndDate.Text);
                project.pmInterval = ParseNullableInt(txtPmInterval.Text);
                project.pmSummaryReports = chkPmSummaryReports.Checked;
                project.annualServiceReport = chkAnnualServiceReport.Checked;
                project.quarterlySummaryReport = NullIfWhiteSpace(txtQuarterlySummaryReport.Text);
                project.trainingReport = chkTrainingReport.Checked;
                project.trainingFrequency = NullIfWhiteSpace(txtTrainingFrequency.Text);
                project.calibrationRequired = chkCalibrationRequired.Checked;
                project.calibrationFrequency = NullIfWhiteSpace(txtCalibrationFrequency.Text);
                project.calibrationType = NullIfWhiteSpace(txtCalibrationType.Text);
                project.comments = NullIfWhiteSpace(txtComments.Text);

                entities.SaveChanges();

                Response.Redirect($"~/AddEditSiteProject.aspx?projectId={project.id}&saved=1", false);
                Context.ApplicationInstance.CompleteRequest();
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            int siteId = GetHiddenInt(hfSiteId);
            string targetUrl = siteId > 0 ? $"~/SiteDetails.aspx?siteId={siteId}" : "~/ManageSites.aspx";

            Response.Redirect(targetUrl, false);
            Context.ApplicationInstance.CompleteRequest();
        }

        protected void gvContracts_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvContracts.EditIndex = e.NewEditIndex;
            BindContracts();
        }

        protected void gvContracts_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvContracts.EditIndex = -1;
            BindContracts();
        }

        protected void gvContracts_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int contractId = Convert.ToInt32(gvContracts.DataKeys[e.RowIndex].Value);
            GridViewRow row = gvContracts.Rows[e.RowIndex];

            using (var entities = new ServiceManagementSystemEntities())
            {
                SiteContract contract = entities.SiteContracts.FirstOrDefault(c => c.id == contractId);
                if (contract == null)
                {
                    ShowError("The selected contract could not be found.");
                    return;
                }

                contract.contractStartDate = ParseNullableDate(GetText(row, "txtEditContractStartDate"));
                contract.contractEndDate = ParseNullableDate(GetText(row, "txtEditContractEndDate"));
                contract.sharePointLink = NullIfWhiteSpace(GetText(row, "txtEditSharePointLink"));
                contract.note = NullIfWhiteSpace(GetText(row, "txtEditContractNote"));

                entities.SaveChanges();
            }

            gvContracts.EditIndex = -1;
            BindContracts();
            ShowSuccess("Contract updated.");
        }

        protected void gvContracts_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int contractId = Convert.ToInt32(gvContracts.DataKeys[e.RowIndex].Value);

            using (var entities = new ServiceManagementSystemEntities())
            {
                SiteContract contract = entities.SiteContracts.FirstOrDefault(c => c.id == contractId);
                if (contract != null)
                {
                    entities.SiteContracts.Remove(contract);
                    entities.SaveChanges();
                }
            }

            BindContracts();
            ShowSuccess("Contract deleted.");
        }

        protected void gvContracts_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (!string.Equals(e.CommandName, "AddContract", StringComparison.OrdinalIgnoreCase))
            {
                return;
            }

            int projectId = GetHiddenInt(hfProjectId);
            if (projectId <= 0)
            {
                ShowError("Save the project before adding contracts.");
                return;
            }

            Control addContainer = gvContracts.FooterRow;
            if (addContainer == null && e.CommandSource is Control)
            {
                addContainer = ((Control)e.CommandSource).NamingContainer;
            }

            if (addContainer == null)
            {
                ShowError("Unable to add a contract from this grid state.");
                return;
            }

            using (var entities = new ServiceManagementSystemEntities())
            {
                SiteContract contract = new SiteContract
                {
                    siteProjectId = projectId,
                    contractStartDate = ParseNullableDate(GetText(addContainer, "txtNewContractStartDate")),
                    contractEndDate = ParseNullableDate(GetText(addContainer, "txtNewContractEndDate")),
                    sharePointLink = NullIfWhiteSpace(GetText(addContainer, "txtNewSharePointLink")),
                    note = NullIfWhiteSpace(GetText(addContainer, "txtNewContractNote"))
                };

                entities.SiteContracts.Add(contract);
                entities.SaveChanges();
            }

            BindContracts();
            ShowSuccess("Contract added.");
        }

        protected string FormatDate(object value)
        {
            DateTime? date = value as DateTime?;
            if (!date.HasValue && value is DateTime)
            {
                date = (DateTime)value;
            }

            return date.HasValue ? date.Value.ToString("d", CultureInfo.CurrentCulture) : string.Empty;
        }

        protected string BindDate(object value)
        {
            DateTime? date = value as DateTime?;
            if (!date.HasValue && value is DateTime)
            {
                date = (DateTime)value;
            }

            return date.HasValue ? date.Value.ToString(DateFormat, CultureInfo.InvariantCulture) : string.Empty;
        }

        private void LoadProjectPage()
        {
            int projectId = GetQueryInt("projectId");
            int siteId = GetQueryInt("siteId");

            if (projectId > 0)
            {
                LoadExistingProject(projectId);
            }
            else if (siteId > 0)
            {
                LoadNewProject(siteId);
            }
            else
            {
                DisablePage("Open Project Details from a site overview.");
                return;
            }

            if (string.Equals(Request.QueryString["saved"], "1", StringComparison.Ordinal))
            {
                ShowSuccess("Project saved.");
            }
        }

        private void LoadExistingProject(int projectId)
        {
            using (var entities = new ServiceManagementSystemEntities())
            {
                SiteProject project = entities.SiteProjects
                    .Include(p => p.Site)
                    .FirstOrDefault(p => p.id == projectId);

                if (project == null)
                {
                    DisablePage("The selected project could not be found.");
                    return;
                }

                hfProjectId.Value = project.id.ToString(CultureInfo.InvariantCulture);
                hfSiteId.Value = project.siteId.ToString(CultureInfo.InvariantCulture);
                string siteName = project.Site != null ? project.Site.name : "Selected site";
                litPageTitle.Text = "Project Details";
                litBreadcrumbProject.Text = string.IsNullOrWhiteSpace(project.projectName) ? "Project Details" : project.projectName;
                lblSite.Text = siteName;
                lnkBreadcrumbSite.Text = siteName;
                lnkBreadcrumbSite.NavigateUrl = $"~/SiteDetails.aspx?siteId={project.siteId}";
                lnkBackToSite.NavigateUrl = $"~/SiteDetails.aspx?siteId={project.siteId}";

                txtProjectCode.Text = project.projectCode;
                txtProjectName.Text = project.projectName;
                txtServiceHandoffDate.Text = FormatInputDate(project.serviceHandoffDate);
                txtWarrantyDocument.Text = project.warrantyDocument;
                txtWarrantyStartDate.Text = FormatInputDate(project.warrantyStartDate);
                txtWarrantyEndDate.Text = FormatInputDate(project.warrantyEndDate);
                txtPmInterval.Text = project.pmInterval.HasValue ? project.pmInterval.Value.ToString(CultureInfo.InvariantCulture) : string.Empty;
                chkPmSummaryReports.Checked = project.pmSummaryReports.GetValueOrDefault();
                chkAnnualServiceReport.Checked = project.annualServiceReport.GetValueOrDefault();
                txtQuarterlySummaryReport.Text = project.quarterlySummaryReport;
                chkTrainingReport.Checked = project.trainingReport.GetValueOrDefault();
                txtTrainingFrequency.Text = project.trainingFrequency;
                chkCalibrationRequired.Checked = project.calibrationRequired.GetValueOrDefault();
                txtCalibrationFrequency.Text = project.calibrationFrequency;
                txtCalibrationType.Text = project.calibrationType;
                txtComments.Text = project.comments;
            }

            BindContracts();
            pnlContracts.Visible = true;
            pnlContractPrompt.Visible = false;
        }

        private void LoadNewProject(int siteId)
        {
            using (var entities = new ServiceManagementSystemEntities())
            {
                Site site = entities.Sites.FirstOrDefault(s => s.id == siteId);
                if (site == null)
                {
                    DisablePage("The selected site could not be found.");
                    return;
                }

                hfSiteId.Value = site.id.ToString(CultureInfo.InvariantCulture);
                hfProjectId.Value = string.Empty;
                litPageTitle.Text = "New Project";
                litBreadcrumbProject.Text = "New Project";
                lblSite.Text = site.name;
                lnkBreadcrumbSite.Text = site.name;
                lnkBreadcrumbSite.NavigateUrl = $"~/SiteDetails.aspx?siteId={site.id}";
                lnkBackToSite.NavigateUrl = $"~/SiteDetails.aspx?siteId={site.id}";
            }

            pnlContracts.Visible = false;
            pnlContractPrompt.Visible = true;
        }

        private void BindContracts()
        {
            int projectId = GetHiddenInt(hfProjectId);
            if (projectId <= 0)
            {
                return;
            }

            using (var entities = new ServiceManagementSystemEntities())
            {
                var contracts = entities.SiteContracts
                    .Where(c => c.siteProjectId == projectId)
                    .OrderByDescending(c => c.contractStartDate)
                    .ThenByDescending(c => c.id)
                    .ToList();

                gvContracts.DataSource = contracts;
                gvContracts.DataBind();
            }
        }

        private void DisablePage(string message)
        {
            pnlProjectForm.Visible = false;
            pnlContracts.Visible = false;
            pnlContractPrompt.Visible = false;
            lnkBackToSite.Visible = false;
            ShowError(message);
        }

        private static string FormatInputDate(DateTime? date)
        {
            return date.HasValue ? date.Value.ToString(DateFormat, CultureInfo.InvariantCulture) : string.Empty;
        }

        private static DateTime? ParseNullableDate(string value)
        {
            if (string.IsNullOrWhiteSpace(value))
            {
                return null;
            }

            DateTime date;
            return DateTime.TryParse(value, CultureInfo.CurrentCulture, DateTimeStyles.None, out date)
                || DateTime.TryParseExact(value, DateFormat, CultureInfo.InvariantCulture, DateTimeStyles.None, out date)
                ? (DateTime?)date
                : null;
        }

        private static int? ParseNullableInt(string value)
        {
            if (string.IsNullOrWhiteSpace(value))
            {
                return null;
            }

            int number;
            return int.TryParse(value, NumberStyles.Integer, CultureInfo.InvariantCulture, out number)
                ? (int?)number
                : null;
        }

        private static string NullIfWhiteSpace(string value)
        {
            return string.IsNullOrWhiteSpace(value) ? null : value.Trim();
        }

        private int GetQueryInt(string key)
        {
            int value;
            return int.TryParse(Request.QueryString[key], NumberStyles.Integer, CultureInfo.InvariantCulture, out value)
                ? value
                : 0;
        }

        private static int GetHiddenInt(HiddenField hiddenField)
        {
            int value;
            return int.TryParse(hiddenField.Value, NumberStyles.Integer, CultureInfo.InvariantCulture, out value)
                ? value
                : 0;
        }

        private static string GetText(Control container, string controlId)
        {
            TextBox textBox = container.FindControl(controlId) as TextBox;
            return textBox == null ? null : textBox.Text;
        }

        private void ShowSuccess(string message)
        {
            lblMessage.CssClass = "alert alert-success d-block";
            lblMessage.Text = message;
        }

        private void ShowError(string message)
        {
            lblMessage.CssClass = "alert alert-danger d-block";
            lblMessage.Text = message;
        }
    }
}
