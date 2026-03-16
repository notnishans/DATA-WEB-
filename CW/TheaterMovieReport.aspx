<%@ Page Title="Theater Movie Report" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="soft-card">
    <h3>Theater Movie &amp; Showtime Report</h3>
    <asp:Label ID="Label1" runat="server" Text="Select Theater: " />
    <asp:DropDownList ID="ddlTheater" runat="server" DataSourceID="SqlTheaters" DataTextField="THEATERNAME" DataValueField="THEATERID" AutoPostBack="True" />
    <asp:Label ID="Label2" runat="server" Text=" Date (optional): " />
    <asp:TextBox ID="txtDate" runat="server" TextMode="Date" AutoPostBack="True" />

    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="True" DataSourceID="SqlReport" AllowPaging="True" />

    <asp:SqlDataSource ID="SqlTheaters" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT THEATERID, THEATERNAME FROM THEATER ORDER BY THEATERNAME" />

    <asp:SqlDataSource ID="SqlReport" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT th.THEATERNAME, th.THEATERLOCATION, h.HALLID, h.HALLNUMBER, m.MOVIETITLE, m.MOVIELANGUAGE, m.MOVIEDURATION, s.SHOWDATE, s.SHOWTIME FROM THEATER th JOIN HALL h ON th.THEATERID = h.THEATERID JOIN SHOW s ON h.HALLID = s.HALLID JOIN MOVIE m ON s.MOVIEID = m.MOVIEID WHERE th.THEATERID = :THEATERID AND (:SHOWDATE IS NULL OR TRUNC(s.SHOWDATE) = TO_DATE(:SHOWDATE, 'YYYY-MM-DD')) ORDER BY s.SHOWDATE, s.SHOWTIME">
        <SelectParameters>
            <asp:ControlParameter Name="THEATERID" ControlID="ddlTheater" PropertyName="SelectedValue" Type="Int32" />
            <asp:ControlParameter Name="SHOWDATE" ControlID="txtDate" PropertyName="Text" Type="String" ConvertEmptyStringToNull="True" />
        </SelectParameters>
    </asp:SqlDataSource>
    </div>
</asp:Content>