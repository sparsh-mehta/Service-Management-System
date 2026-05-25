<%@ Page Title="Sites" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ManageSites.aspx.cs" Inherits="ServiceManagementSystem.ManageSites" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <nav aria-label="breadcrumb" class="mb-3">
        <ol class="breadcrumb mb-0">
            <li class="breadcrumb-item"><a runat="server" href="~/Default.aspx">Dashboard</a></li>
            <li class="breadcrumb-item active" aria-current="page">Sites</li>
        </ol>
    </nav>

    <div class="d-flex justify-content-between align-items-start mb-4">
        <div>
            <h1 class="h2 mb-1">Sites</h1>
            <p class="text-muted mb-0">Search sites and open a site overview to manage projects, SLA notes, and PM details.</p>
        </div>
        <asp:HyperLink runat="server" NavigateUrl="~/Default.aspx" CssClass="btn btn-outline-secondary">Back to Dashboard</asp:HyperLink>
    </div>

    <asp:Label ID="lblMessage" runat="server" EnableViewState="false"></asp:Label>

    <div class="row g-2 align-items-end mb-3">
        <div class="col-md-8">
            <asp:Label runat="server" AssociatedControlID="txtSearch" CssClass="form-label" Text="Search"></asp:Label>
            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search by site, jurisdiction, type, or owner"></asp:TextBox>
        </div>
        <div class="col-md-4">
            <asp:Button ID="btnSearch" runat="server" CssClass="btn btn-primary" Text="Search" OnClick="btnSearch_Click" />
            <asp:Button ID="btnClear" runat="server" CssClass="btn btn-outline-secondary ms-2" Text="Clear" OnClick="btnClear_Click" CausesValidation="false" />
        </div>
    </div>

    <asp:GridView ID="gvSites" runat="server" CssClass="table table-striped table-bordered align-middle"
        AutoGenerateColumns="False" GridLines="None" EmptyDataText="No sites found.">
        <Columns>
            <asp:BoundField DataField="Name" HeaderText="Name" />
            <asp:BoundField DataField="Jurisdiction" HeaderText="Jurisdiction" />
            <asp:BoundField DataField="SiteType" HeaderText="Type" />
            <asp:BoundField DataField="SiteOwner" HeaderText="Owner" />
            <asp:BoundField DataField="ProjectCount" HeaderText="Projects" />
            <asp:TemplateField HeaderText="Open">
                <ItemTemplate>
                    <asp:HyperLink runat="server" CssClass="btn btn-sm btn-primary"
                        NavigateUrl='<%# Eval("Id", "~/SiteDetails.aspx?siteId={0}") %>' Text="Open"></asp:HyperLink>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
</asp:Content>
