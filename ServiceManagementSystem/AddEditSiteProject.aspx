<%@ Page Title="Project Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AddEditSiteProject.aspx.cs" Inherits="ServiceManagementSystem.AddEditSiteProject" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <asp:HiddenField ID="hfSiteId" runat="server" />
    <asp:HiddenField ID="hfProjectId" runat="server" />

    <nav aria-label="breadcrumb" class="mb-3">
        <ol class="breadcrumb mb-0">
            <li class="breadcrumb-item"><a runat="server" href="~/Default.aspx">Dashboard</a></li>
            <li class="breadcrumb-item"><a runat="server" href="~/ManageSites.aspx">Sites</a></li>
            <li class="breadcrumb-item">
                <asp:HyperLink ID="lnkBreadcrumbSite" runat="server" Text="Site Overview"></asp:HyperLink>
            </li>
            <li class="breadcrumb-item active" aria-current="page">
                <asp:Literal ID="litBreadcrumbProject" runat="server" Text="Project Details"></asp:Literal>
            </li>
        </ol>
    </nav>

    <div class="d-flex justify-content-between align-items-start mb-3">
        <div>
            <h1 class="h3 mb-1">
                <asp:Literal ID="litPageTitle" runat="server" Text="Project Details"></asp:Literal>
            </h1>
            <asp:Label ID="lblSite" runat="server" CssClass="text-muted"></asp:Label>
        </div>
        <asp:HyperLink ID="lnkBackToSite" runat="server" CssClass="btn btn-outline-secondary" Text="Back to Site"></asp:HyperLink>
    </div>

    <asp:Label ID="lblMessage" runat="server" EnableViewState="false"></asp:Label>
    <asp:ValidationSummary ID="vsProject" runat="server" CssClass="alert alert-danger" ValidationGroup="Project" />

    <asp:Panel ID="pnlProjectForm" runat="server">
        <div class="row g-3">
            <div class="col-md-4">
                <asp:Label runat="server" AssociatedControlID="txtProjectCode" CssClass="form-label" Text="Project Code"></asp:Label>
                <asp:TextBox ID="txtProjectCode" runat="server" CssClass="form-control" MaxLength="50"></asp:TextBox>
            </div>
            <div class="col-md-8">
                <asp:Label runat="server" AssociatedControlID="txtProjectName" CssClass="form-label" Text="Project Name"></asp:Label>
                <asp:TextBox ID="txtProjectName" runat="server" CssClass="form-control" MaxLength="200"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvProjectName" runat="server" ControlToValidate="txtProjectName"
                    CssClass="text-danger" Display="Dynamic" ErrorMessage="Project name is required." ValidationGroup="Project"></asp:RequiredFieldValidator>
            </div>

            <div class="col-md-4">
                <asp:Label runat="server" AssociatedControlID="txtServiceHandoffDate" CssClass="form-label" Text="Service Handoff Date"></asp:Label>
                <asp:TextBox ID="txtServiceHandoffDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
            </div>
            <div class="col-md-8">
                <asp:Label runat="server" AssociatedControlID="txtWarrantyDocument" CssClass="form-label" Text="Warranty Document"></asp:Label>
                <asp:TextBox ID="txtWarrantyDocument" runat="server" CssClass="form-control" MaxLength="500"></asp:TextBox>
            </div>

            <div class="col-md-4">
                <asp:Label runat="server" AssociatedControlID="txtWarrantyStartDate" CssClass="form-label" Text="Warranty Start Date"></asp:Label>
                <asp:TextBox ID="txtWarrantyStartDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
            </div>
            <div class="col-md-4">
                <asp:Label runat="server" AssociatedControlID="txtWarrantyEndDate" CssClass="form-label" Text="Warranty End Date"></asp:Label>
                <asp:TextBox ID="txtWarrantyEndDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
            </div>
            <div class="col-md-4">
                <asp:Label runat="server" AssociatedControlID="txtPmInterval" CssClass="form-label" Text="PM Interval (months)"></asp:Label>
                <asp:TextBox ID="txtPmInterval" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
                <asp:RangeValidator ID="rvPmInterval" runat="server" ControlToValidate="txtPmInterval"
                    CssClass="text-danger" Display="Dynamic" ErrorMessage="PM interval must be between 1 and 120."
                    MaximumValue="120" MinimumValue="1" Type="Integer" ValidationGroup="Project"></asp:RangeValidator>
            </div>

            <div class="col-md-4">
                <div class="form-check mt-4">
                    <asp:CheckBox ID="chkPmSummaryReports" runat="server" CssClass="form-check-input" />
                    <asp:Label runat="server" AssociatedControlID="chkPmSummaryReports" CssClass="form-check-label" Text="PM Summary Reports"></asp:Label>
                </div>
            </div>
            <div class="col-md-4">
                <div class="form-check mt-4">
                    <asp:CheckBox ID="chkAnnualServiceReport" runat="server" CssClass="form-check-input" />
                    <asp:Label runat="server" AssociatedControlID="chkAnnualServiceReport" CssClass="form-check-label" Text="Annual Service Report"></asp:Label>
                </div>
            </div>
            <div class="col-md-4">
                <div class="form-check mt-4">
                    <asp:CheckBox ID="chkTrainingReport" runat="server" CssClass="form-check-input" />
                    <asp:Label runat="server" AssociatedControlID="chkTrainingReport" CssClass="form-check-label" Text="Training Report"></asp:Label>
                </div>
            </div>

            <div class="col-md-4">
                <asp:Label runat="server" AssociatedControlID="txtQuarterlySummaryReport" CssClass="form-label" Text="Quarterly Summary Report"></asp:Label>
                <asp:TextBox ID="txtQuarterlySummaryReport" runat="server" CssClass="form-control" MaxLength="200"></asp:TextBox>
            </div>
            <div class="col-md-4">
                <asp:Label runat="server" AssociatedControlID="txtTrainingFrequency" CssClass="form-label" Text="Training Frequency"></asp:Label>
                <asp:TextBox ID="txtTrainingFrequency" runat="server" CssClass="form-control" MaxLength="50"></asp:TextBox>
            </div>
            <div class="col-md-4">
                <div class="form-check mt-4">
                    <asp:CheckBox ID="chkCalibrationRequired" runat="server" CssClass="form-check-input" />
                    <asp:Label runat="server" AssociatedControlID="chkCalibrationRequired" CssClass="form-check-label" Text="Calibration Required"></asp:Label>
                </div>
            </div>

            <div class="col-md-6">
                <asp:Label runat="server" AssociatedControlID="txtCalibrationFrequency" CssClass="form-label" Text="Calibration Frequency"></asp:Label>
                <asp:TextBox ID="txtCalibrationFrequency" runat="server" CssClass="form-control" MaxLength="50"></asp:TextBox>
            </div>
            <div class="col-md-6">
                <asp:Label runat="server" AssociatedControlID="txtCalibrationType" CssClass="form-label" Text="Calibration Type"></asp:Label>
                <asp:TextBox ID="txtCalibrationType" runat="server" CssClass="form-control" MaxLength="100"></asp:TextBox>
            </div>

            <div class="col-12">
                <asp:Label runat="server" AssociatedControlID="txtComments" CssClass="form-label" Text="Comments"></asp:Label>
                <asp:TextBox ID="txtComments" runat="server" CssClass="form-control" Rows="4" TextMode="MultiLine"></asp:TextBox>
            </div>
        </div>

        <div class="mt-4">
            <asp:Button ID="btnSave" runat="server" CssClass="btn btn-primary" Text="Save Project"
                ValidationGroup="Project" OnClick="btnSave_Click" />
            <asp:Button ID="btnCancel" runat="server" CssClass="btn btn-outline-secondary ms-2" Text="Cancel"
                CausesValidation="false" OnClick="btnCancel_Click" />
        </div>
    </asp:Panel>

    <asp:Panel ID="pnlContracts" runat="server" CssClass="mt-5">
        <h2 class="h4">Contracts</h2>
        <asp:GridView ID="gvContracts" runat="server" CssClass="table table-striped table-bordered align-middle"
            AutoGenerateColumns="False" DataKeyNames="id" ShowFooter="True" ShowHeaderWhenEmpty="True"
            OnRowEditing="gvContracts_RowEditing" OnRowCancelingEdit="gvContracts_RowCancelingEdit"
            OnRowUpdating="gvContracts_RowUpdating" OnRowDeleting="gvContracts_RowDeleting"
            OnRowCommand="gvContracts_RowCommand">
            <Columns>
                <asp:TemplateField HeaderText="Start Date">
                    <ItemTemplate><%# FormatDate(Eval("contractStartDate")) %></ItemTemplate>
                    <EditItemTemplate>
                        <asp:TextBox ID="txtEditContractStartDate" runat="server" CssClass="form-control"
                            TextMode="Date" Text='<%# BindDate(Eval("contractStartDate")) %>'></asp:TextBox>
                    </EditItemTemplate>
                    <FooterTemplate>
                        <asp:TextBox ID="txtNewContractStartDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </FooterTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="End Date">
                    <ItemTemplate><%# FormatDate(Eval("contractEndDate")) %></ItemTemplate>
                    <EditItemTemplate>
                        <asp:TextBox ID="txtEditContractEndDate" runat="server" CssClass="form-control"
                            TextMode="Date" Text='<%# BindDate(Eval("contractEndDate")) %>'></asp:TextBox>
                    </EditItemTemplate>
                    <FooterTemplate>
                        <asp:TextBox ID="txtNewContractEndDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </FooterTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="SharePoint Link">
                    <ItemTemplate>
                        <asp:HyperLink runat="server" NavigateUrl='<%# Eval("sharePointLink") %>' Text='<%# Eval("sharePointLink") %>' Target="_blank"></asp:HyperLink>
                    </ItemTemplate>
                    <EditItemTemplate>
                        <asp:TextBox ID="txtEditSharePointLink" runat="server" CssClass="form-control"
                            Text='<%# Bind("sharePointLink") %>' MaxLength="1000"></asp:TextBox>
                    </EditItemTemplate>
                    <FooterTemplate>
                        <asp:TextBox ID="txtNewSharePointLink" runat="server" CssClass="form-control" MaxLength="1000"></asp:TextBox>
                    </FooterTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Note">
                    <ItemTemplate><%# Eval("note") %></ItemTemplate>
                    <EditItemTemplate>
                        <asp:TextBox ID="txtEditContractNote" runat="server" CssClass="form-control"
                            Text='<%# Bind("note") %>' TextMode="MultiLine" Rows="2"></asp:TextBox>
                    </EditItemTemplate>
                    <FooterTemplate>
                        <asp:TextBox ID="txtNewContractNote" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2"></asp:TextBox>
                    </FooterTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:LinkButton runat="server" CommandName="Edit" CssClass="btn btn-sm btn-outline-primary" Text="Edit"></asp:LinkButton>
                        <asp:LinkButton runat="server" CommandName="Delete" CssClass="btn btn-sm btn-outline-danger ms-1"
                            Text="Delete" OnClientClick="return confirm('Delete this contract?');"></asp:LinkButton>
                    </ItemTemplate>
                    <EditItemTemplate>
                        <asp:LinkButton runat="server" CommandName="Update" CssClass="btn btn-sm btn-primary" Text="Save"></asp:LinkButton>
                        <asp:LinkButton runat="server" CommandName="Cancel" CssClass="btn btn-sm btn-outline-secondary ms-1" Text="Cancel"></asp:LinkButton>
                    </EditItemTemplate>
                    <FooterTemplate>
                        <asp:LinkButton runat="server" CommandName="AddContract" CssClass="btn btn-sm btn-success" Text="Add Contract"></asp:LinkButton>
                    </FooterTemplate>
                </asp:TemplateField>
            </Columns>
            <EmptyDataTemplate>
                <div class="alert alert-info">No contracts yet.</div>
                <div class="row g-2 align-items-end">
                    <div class="col-md-2">
                        <label class="form-label" for="txtNewContractStartDate">Start Date</label>
                        <asp:TextBox ID="txtNewContractStartDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>
                    <div class="col-md-2">
                        <label class="form-label" for="txtNewContractEndDate">End Date</label>
                        <asp:TextBox ID="txtNewContractEndDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label" for="txtNewSharePointLink">SharePoint Link</label>
                        <asp:TextBox ID="txtNewSharePointLink" runat="server" CssClass="form-control" MaxLength="1000"></asp:TextBox>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label" for="txtNewContractNote">Note</label>
                        <asp:TextBox ID="txtNewContractNote" runat="server" CssClass="form-control"></asp:TextBox>
                    </div>
                    <div class="col-md-2">
                        <asp:LinkButton runat="server" CommandName="AddContract" CssClass="btn btn-success w-100" Text="Add Contract"></asp:LinkButton>
                    </div>
                </div>
            </EmptyDataTemplate>
        </asp:GridView>
    </asp:Panel>

    <asp:Panel ID="pnlContractPrompt" runat="server" CssClass="alert alert-info mt-5">
        Save the project before adding contracts.
    </asp:Panel>
</asp:Content>
