<%@ Page Title="About" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="CW.About" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <main aria-labelledby="title" class="soft-card">
        <h2 id="title">User Manual</h2>
        <p>This system helps manage users, movies, theaters, halls, shows, bookings, tickets, payments and reports.</p>

        <h4>How to use</h4>
        <ol>
            <li>Go to <strong>Dashboard</strong> for quick access cards.</li>
            <li>Use <strong>Menu</strong> in the top navigation to open any Basic Form or Report.</li>
            <li>On each Basic Form:
                <ul>
                    <li>Click <strong>New</strong> to insert a record.</li>
                    <li>Click <strong>Edit</strong> to update selected record.</li>
                    <li>Use row checkbox + <strong>Delete Checked</strong> to delete safely.</li>
                    <li>Use GridView <strong>Select</strong> to load record into FormView.</li>
                </ul>
            </li>
            <li>For reports, choose filter values and review generated results.</li>
        </ol>

        <h4>Tips</h4>
        <ul>
            <li>Fill all required fields marked with `*`.</li>
            <li>For date fields, enter valid date format.</li>
            <li>If delete is blocked, the record is referenced by child records.</li>
        </ul>
    </main>
</asp:Content>
