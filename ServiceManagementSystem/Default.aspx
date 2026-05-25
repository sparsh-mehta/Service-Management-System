<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="ServiceManagementSystem._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex justify-content-between align-items-start mb-4">
        <div>
            <h1 class="h2 mb-2">Service Management System</h1>
            <p class="text-muted mb-0">Start with sites, drill into site details, then manage project and contract records.</p>
        </div>
        <asp:HyperLink ID="lnkManageSites" runat="server" CssClass="btn btn-primary" NavigateUrl="~/ManageSites.aspx">
            Manage Sites
        </asp:HyperLink>
    </div>

    <asp:Label ID="lblMessage" runat="server" EnableViewState="false"></asp:Label>

    <div class="row g-3 mb-4">
        <div class="col-md-4">
            <div class="border rounded p-3 h-100">
                <div class="text-muted small">Sites</div>
                <div class="display-6">
                    <asp:Literal ID="litSiteCount" runat="server" Text="0"></asp:Literal>
                </div>
                <asp:HyperLink runat="server" NavigateUrl="~/ManageSites.aspx" CssClass="stretched-link text-decoration-none">
                    View all sites
                </asp:HyperLink>
            </div>
        </div>
        <div class="col-md-4">
            <div class="border rounded p-3 h-100">
                <div class="text-muted small">Site Projects</div>
                <div class="display-6">
                    <asp:Literal ID="litProjectCount" runat="server" Text="0"></asp:Literal>
                </div>
                <span class="text-muted">Open a site to add or edit projects.</span>
            </div>
        </div>
        <div class="col-md-4">
            <div class="border rounded p-3 h-100">
                <div class="text-muted small">Contracts</div>
                <div class="display-6">
                    <asp:Literal ID="litContractCount" runat="server" Text="0"></asp:Literal>
                </div>
                <span class="text-muted">Contracts live under site projects.</span>
            </div>
        </div>
    </div>

    <div class="border rounded p-4">
        <h2 class="h4 mb-3">Workflow</h2>
        <div class="row g-3">
            <div class="col-md-4">
                <div class="fw-semibold">1. Manage Sites</div>
                <div class="text-muted">Search and choose the site you want to work on.</div>
            </div>
            <div class="col-md-4">
                <div class="fw-semibold">2. Site Details</div>
                <div class="text-muted">Review projects, SLA notes, and PM information for the selected site.</div>
            </div>
            <div class="col-md-4">
                <div class="fw-semibold">3. Add/Edit Project</div>
                <div class="text-muted">Maintain project information and related site contracts.</div>
            </div>
        </div>
    </div>
</asp:Content>
