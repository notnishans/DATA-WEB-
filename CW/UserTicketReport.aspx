<%@ Page Title="User Ticket Report" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="soft-card">
    <h3>User Ticket Report (Last 6 Months)</h3>
    <asp:Label ID="Label1" runat="server" Text="Select User: " />
    <asp:DropDownList ID="ddlUser" runat="server" DataSourceID="SqlUsers" DataTextField="USERNAME" DataValueField="USERID" AutoPostBack="True" />
    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="True" DataSourceID="SqlReport" AllowPaging="True" />

    <asp:SqlDataSource ID="SqlUsers" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT USERID, USERNAME FROM USER_ACCOUNT ORDER BY USERID" />

    <asp:SqlDataSource ID="SqlReport" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT ua.USERID, ua.USERNAME, t.TICKETID, t.SEATSTATUS, t.FINALTICKETPRICE, b.BOOKINGDATETIME, s.SHOWDATE, s.SHOWTIME, m.MOVIETITLE FROM USER_ACCOUNT ua JOIN BOOKING b ON ua.USERID = b.USERID JOIN TICKET t ON b.BOOKINGID = t.BOOKINGID JOIN SHOW s ON b.SHOWID = s.SHOWID JOIN MOVIE m ON s.MOVIEID = m.MOVIEID WHERE ua.USERID = :USERID AND b.BOOKINGDATETIME >= ADD_MONTHS(SYSDATE, -6) ORDER BY b.BOOKINGDATETIME DESC">
        <SelectParameters>
            <asp:ControlParameter Name="USERID" ControlID="ddlUser" PropertyName="SelectedValue" Type="Int32" />
        </SelectParameters>
    </asp:SqlDataSource>
    </div>
</asp:Content>