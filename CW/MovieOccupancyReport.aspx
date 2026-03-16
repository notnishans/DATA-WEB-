<%@ Page Title="Movie Occupancy Report" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="soft-card">
    <h3>Movie Occupancy Top 3 Theaters</h3>
    <asp:Label ID="Label1" runat="server" Text="Select Movie: " />
    <asp:DropDownList ID="ddlMovie" runat="server" DataSourceID="SqlMovies" DataTextField="MOVIETITLE" DataValueField="MOVIEID" AutoPostBack="True" />

    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataSourceID="SqlReport" AllowPaging="True">
        <Columns>
            <asp:BoundField DataField="THEATERNAME" HeaderText="THEATERNAME" />
            <asp:BoundField DataField="THEATERLOCATION" HeaderText="THEATERLOCATION" />
            <asp:BoundField DataField="TOTAL_SHOWS" HeaderText="TOTAL_SHOWS" />
            <asp:BoundField DataField="TOTAL_SEATS" HeaderText="TOTAL_SEATS" />
            <asp:BoundField DataField="PAID_TICKETS" HeaderText="PAID_TICKETS" />
            <asp:BoundField DataField="OCCUPANCY_PCT" HeaderText="OCCUPANCY_PCT" DataFormatString="{0:N2}%" />
        </Columns>
    </asp:GridView>

    <asp:SqlDataSource ID="SqlMovies" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT MOVIEID, MOVIETITLE FROM MOVIE ORDER BY MOVIETITLE" />

    <asp:SqlDataSource ID="SqlReport" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT * FROM ( SELECT th.THEATERNAME, th.THEATERLOCATION, COUNT(s.SHOWID) AS TOTAL_SHOWS, SUM(h.HALLCAPACITY) AS TOTAL_SEATS, SUM(NVL(pt.PAID_TICKETS,0)) AS PAID_TICKETS, ROUND((SUM(NVL(pt.PAID_TICKETS,0)) * 100) / NULLIF(SUM(h.HALLCAPACITY),0), 2) AS OCCUPANCY_PCT FROM SHOW s JOIN HALL h ON s.HALLID = h.HALLID JOIN THEATER th ON h.THEATERID = th.THEATERID LEFT JOIN ( SELECT b.SHOWID, COUNT(t.TICKETID) AS PAID_TICKETS FROM BOOKING b JOIN PAYMENT p ON p.BOOKINGID = b.BOOKINGID JOIN TICKET t ON t.BOOKINGID = b.BOOKINGID GROUP BY b.SHOWID ) pt ON pt.SHOWID = s.SHOWID WHERE s.MOVIEID = :MOVIEID GROUP BY th.THEATERNAME, th.THEATERLOCATION ORDER BY OCCUPANCY_PCT DESC ) WHERE ROWNUM <= 3">
        <SelectParameters>
            <asp:ControlParameter Name="MOVIEID" ControlID="ddlMovie" PropertyName="SelectedValue" Type="Int32" />
        </SelectParameters>
    </asp:SqlDataSource>
    </div>
</asp:Content>