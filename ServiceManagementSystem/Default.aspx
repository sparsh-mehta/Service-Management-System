<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="ServiceManagementSystem._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex justify-content-between align-items-start mb-4">
        <div>
            <h1 class="h2 mb-2">Service Management System</h1>
            <p class="text-muted mb-0">Open the site list to review sites, projects, contracts, SLA notes, and PM records.</p>
        </div>
        <asp:HyperLink ID="lnkManageSites" runat="server" CssClass="btn btn-primary" NavigateUrl="~/ManageSites.aspx">
            View Sites
        </asp:HyperLink>
    </div>

    <asp:Label ID="lblMessage" runat="server" EnableViewState="false"></asp:Label>

    <div class="border-top pt-3 text-muted">
        <asp:Literal ID="litSiteCount" runat="server" Text="0"></asp:Literal> sites
        <span class="mx-2">|</span>
        <asp:Literal ID="litProjectCount" runat="server" Text="0"></asp:Literal> projects
        <span class="mx-2">|</span>
        <asp:Literal ID="litContractCount" runat="server" Text="0"></asp:Literal> contracts
    </div>
</asp:Content>
