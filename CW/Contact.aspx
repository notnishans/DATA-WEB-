<%@ Page Title="Contact" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="CW.Contact" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <main aria-labelledby="title" class="soft-card">
        <h2 id="title">Contact Us</h2>
        <p>For project support, feedback or bug reporting, use the channels below.</p>

        <address>
            <strong>Project Owner:</strong> Nishan<br />
            <strong>Email:</strong> <a href="mailto:notnishans@example.com">notnishans@example.com</a><br />
            <strong>GitHub:</strong> <a href="https://github.com/notnishans" target="_blank">github.com/notnishans</a><br />
            <strong>Response Time:</strong> Within 24-48 hours
        </address>

        <p>If you report an issue, please include:</p>
        <ul>
            <li>Page name</li>
            <li>Action performed</li>
            <li>Error message/screenshot</li>
        </ul>
    </main>
</asp:Content>
