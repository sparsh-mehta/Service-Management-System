<%@ Page Title="Site Overview" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="SiteDetails.aspx.cs" Inherits="ServiceManagementSystem.SiteDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <asp:HiddenField ID="hfSiteId" runat="server" />

    <nav aria-label="breadcrumb" class="mb-3">
        <ol class="breadcrumb mb-0">
            <li class="breadcrumb-item"><a runat="server" href="~/Default.aspx">Dashboard</a></li>
            <li class="breadcrumb-item"><a runat="server" href="~/ManageSites.aspx">Sites</a></li>
            <li class="breadcrumb-item active" aria-current="page">
                <asp:Literal ID="litBreadcrumbSite" runat="server" Text="Site Overview"></asp:Literal>
            </li>
        </ol>
    </nav>

    <div class="d-flex justify-content-between align-items-start mb-4">
        <div>
            <h1 class="h2 mb-1">
                Site Overview
            </h1>
            <p class="text-muted mb-0">
                <asp:Literal ID="litSiteSubtitle" runat="server"></asp:Literal>
            </p>
        </div>
        <div>
            <asp:HyperLink runat="server" NavigateUrl="~/ManageSites.aspx" CssClass="btn btn-outline-secondary">Back to Sites</asp:HyperLink>
            <asp:HyperLink ID="lnkAddProject" runat="server" CssClass="btn btn-primary ms-2">New Project</asp:HyperLink>
        </div>
    </div>

    <asp:Label ID="lblMessage" runat="server" EnableViewState="false"></asp:Label>

    <asp:Panel ID="pnlSite" runat="server">
        <div class="row g-3 mb-4">
            <div class="col-md-3">
                <div class="border rounded p-3 h-100">
                    <div class="text-muted small">Jurisdiction</div>
                    <div class="fw-semibold"><asp:Literal ID="litJurisdiction" runat="server"></asp:Literal></div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="border rounded p-3 h-100">
                    <div class="text-muted small">Type</div>
                    <div class="fw-semibold"><asp:Literal ID="litSiteType" runat="server"></asp:Literal></div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="border rounded p-3 h-100">
                    <div class="text-muted small">Owner</div>
                    <div class="fw-semibold"><asp:Literal ID="litSiteOwner" runat="server"></asp:Literal></div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="border rounded p-3 h-100">
                    <div class="text-muted small">GPS</div>
                    <div class="fw-semibold"><asp:Literal ID="litGps" runat="server"></asp:Literal></div>
                </div>
            </div>
        </div>

        <section class="mb-5">
            <div class="d-flex justify-content-between align-items-center mb-2">
                <h2 class="h4 mb-0">Projects</h2>
                <asp:HyperLink ID="lnkAddProjectInline" runat="server" CssClass="btn btn-sm btn-primary">New Project</asp:HyperLink>
            </div>
            <asp:Panel ID="pnlNoProjects" runat="server" CssClass="alert alert-info">
                No projects yet.
                <asp:HyperLink ID="lnkAddProjectEmpty" runat="server" CssClass="alert-link ms-1">New Project</asp:HyperLink>
            </asp:Panel>
            <asp:GridView ID="gvProjects" runat="server" CssClass="table table-striped table-bordered align-middle"
                AutoGenerateColumns="False" GridLines="None" EmptyDataText="No projects have been added for this site.">
                <Columns>
                    <asp:BoundField DataField="ProjectName" HeaderText="Project" />
                    <asp:BoundField DataField="ProjectCode" HeaderText="Code" />
                    <asp:BoundField DataField="WarrantyEndDate" HeaderText="Warranty End" />
                    <asp:BoundField DataField="ContractCount" HeaderText="Contracts" />
                    <asp:TemplateField HeaderText="Edit">
                        <ItemTemplate>
                            <asp:HyperLink runat="server" CssClass="btn btn-sm btn-outline-primary"
                                NavigateUrl='<%# Eval("Id", "~/AddEditSiteProject.aspx?projectId={0}") %>' Text="Edit"></asp:HyperLink>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </section>

        <section class="mb-5">
            <h2 class="h4">SLA Notes</h2>
            <asp:Repeater ID="rptSlaNotes" runat="server">
                <ItemTemplate>
                    <div class="border rounded p-3 mb-2"><%# Eval("slaNote") %></div>
                </ItemTemplate>
            </asp:Repeater>
            <asp:Panel ID="pnlNoSlaNotes" runat="server" CssClass="alert alert-info">No SLA notes yet.</asp:Panel>
        </section>

        <section class="mb-5">
            <h2 class="h4">PM Schedule</h2>
            <asp:GridView ID="gvPmSchedule" runat="server" CssClass="table table-striped table-bordered align-middle"
                AutoGenerateColumns="False" GridLines="None" EmptyDataText="No PM schedule yet.">
                <Columns>
                    <asp:BoundField DataField="Year" HeaderText="Year" />
                    <asp:BoundField DataField="FirstPMMonth" HeaderText="First PM Month" />
                    <asp:BoundField DataField="SecondPMMonth" HeaderText="Second PM Month" />
                </Columns>
            </asp:GridView>
        </section>

        <section>
            <h2 class="h4">PM History</h2>
            <asp:GridView ID="gvPmEvents" runat="server" CssClass="table table-striped table-bordered align-middle"
                AutoGenerateColumns="False" GridLines="None" EmptyDataText="No PM events yet.">
                <Columns>
                    <asp:BoundField DataField="PmDate" HeaderText="Date" />
                    <asp:BoundField DataField="Completed" HeaderText="Completed" />
                    <asp:BoundField DataField="ReasonPMMissed" HeaderText="Reason Missed" />
                </Columns>
            </asp:GridView>
        </section>
    </asp:Panel>
</asp:Content>
