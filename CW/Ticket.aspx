<%@ Page Language="C#" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Ticket Details</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h3>Ticket Details</h3>
            <asp:FormView ID="FormView1" runat="server" DataSourceID="SqlDataSource1" DataKeyNames="TICKETID" DefaultMode="ReadOnly">
                <EditItemTemplate>
                    TICKETID:
                    <asp:Label ID="TICKETIDLabel1" runat="server" Text='<%# Eval("TICKETID") %>' />
                    <br />
                    SEATSTATUS:
                    <asp:TextBox ID="SEATSTATUSTextBox" runat="server" Text='<%# Bind("SEATSTATUS") %>' />
                    <asp:RequiredFieldValidator ID="SEATSTATUSRequiredEdit" runat="server" ControlToValidate="SEATSTATUSTextBox" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    BASETICKETPRICE:
                    <asp:TextBox ID="BASETICKETPRICETextBox" runat="server" Text='<%# Bind("BASETICKETPRICE") %>' />
                    <asp:RequiredFieldValidator ID="BASETICKETPRICERequiredEdit" runat="server" ControlToValidate="BASETICKETPRICETextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="BASETICKETPRICETypeEdit" runat="server" ControlToValidate="BASETICKETPRICETextBox" Operator="DataTypeCheck" Type="Double" ErrorMessage="(number)" Display="Dynamic" />
                    <br />
                    FINALTICKETPRICE:
                    <asp:TextBox ID="FINALTICKETPRICETextBox" runat="server" Text='<%# Bind("FINALTICKETPRICE") %>' />
                    <asp:RequiredFieldValidator ID="FINALTICKETPRICERequiredEdit" runat="server" ControlToValidate="FINALTICKETPRICETextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="FINALTICKETPRICETypeEdit" runat="server" ControlToValidate="FINALTICKETPRICETextBox" Operator="DataTypeCheck" Type="Double" ErrorMessage="(number)" Display="Dynamic" />
                    <br />
                    BOOKINGID:
                    <asp:DropDownList ID="BOOKINGIDDropDownList" runat="server" DataSourceID="SqlBookings" DataTextField="BOOKINGID" DataValueField="BOOKINGID" SelectedValue='<%# Bind("BOOKINGID") %>' />
                    <asp:RequiredFieldValidator ID="BOOKINGIDRequiredEdit" runat="server" ControlToValidate="BOOKINGIDDropDownList" InitialValue="" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    SEATID:
                    <asp:DropDownList ID="SEATIDDropDownList" runat="server" DataSourceID="SqlSeats" DataTextField="SEATID" DataValueField="SEATID" SelectedValue='<%# Bind("SEATID") %>' />
                    <asp:RequiredFieldValidator ID="SEATIDRequiredEdit" runat="server" ControlToValidate="SEATIDDropDownList" InitialValue="" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    <asp:LinkButton ID="UpdateButton" runat="server" CommandName="Update" Text="Update" CausesValidation="True" />
                    <asp:LinkButton ID="UpdateCancelButton" runat="server" CommandName="Cancel" Text="Cancel" CausesValidation="False" />
                </EditItemTemplate>
                <InsertItemTemplate>
                    TICKETID:
                    <asp:Label ID="TICKETIDAutoLabel" runat="server" Text="(Auto-generated)" />
                    <br />
                    SEATSTATUS:
                    <asp:TextBox ID="SEATSTATUSTextBox" runat="server" Text='<%# Bind("SEATSTATUS") %>' />
                    <asp:RequiredFieldValidator ID="SEATSTATUSRequiredInsert" runat="server" ControlToValidate="SEATSTATUSTextBox" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    BASETICKETPRICE:
                    <asp:TextBox ID="BASETICKETPRICETextBox" runat="server" Text='<%# Bind("BASETICKETPRICE") %>' />
                    <asp:RequiredFieldValidator ID="BASETICKETPRICERequiredInsert" runat="server" ControlToValidate="BASETICKETPRICETextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="BASETICKETPRICETypeInsert" runat="server" ControlToValidate="BASETICKETPRICETextBox" Operator="DataTypeCheck" Type="Double" ErrorMessage="(number)" Display="Dynamic" />
                    <br />
                    FINALTICKETPRICE:
                    <asp:TextBox ID="FINALTICKETPRICETextBox" runat="server" Text='<%# Bind("FINALTICKETPRICE") %>' />
                    <asp:RequiredFieldValidator ID="FINALTICKETPRICERequiredInsert" runat="server" ControlToValidate="FINALTICKETPRICETextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="FINALTICKETPRICETypeInsert" runat="server" ControlToValidate="FINALTICKETPRICETextBox" Operator="DataTypeCheck" Type="Double" ErrorMessage="(number)" Display="Dynamic" />
                    <br />
                    BOOKINGID:
                    <asp:DropDownList ID="BOOKINGIDDropDownList" runat="server" DataSourceID="SqlBookings" DataTextField="BOOKINGID" DataValueField="BOOKINGID" SelectedValue='<%# Bind("BOOKINGID") %>' />
                    <asp:RequiredFieldValidator ID="BOOKINGIDRequiredInsert" runat="server" ControlToValidate="BOOKINGIDDropDownList" InitialValue="" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    SEATID:
                    <asp:DropDownList ID="SEATIDDropDownList" runat="server" DataSourceID="SqlSeats" DataTextField="SEATID" DataValueField="SEATID" SelectedValue='<%# Bind("SEATID") %>' />
                    <asp:RequiredFieldValidator ID="SEATIDRequiredInsert" runat="server" ControlToValidate="SEATIDDropDownList" InitialValue="" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    <asp:LinkButton ID="InsertButton" runat="server" CommandName="Insert" Text="Insert" CausesValidation="True" />
                    <asp:LinkButton ID="InsertCancelButton" runat="server" CommandName="Cancel" Text="Cancel" CausesValidation="False" />
                </InsertItemTemplate>
                <ItemTemplate>
                    TICKETID:
                    <asp:Label ID="TICKETIDLabel" runat="server" Text='<%# Eval("TICKETID") %>' />
                    <br />
                    SEATSTATUS:
                    <asp:Label ID="SEATSTATUSLabel" runat="server" Text='<%# Bind("SEATSTATUS") %>' />
                    <br />
                    BASETICKETPRICE:
                    <asp:Label ID="BASETICKETPRICELabel" runat="server" Text='<%# Bind("BASETICKETPRICE") %>' />
                    <br />
                    FINALTICKETPRICE:
                    <asp:Label ID="FINALTICKETPRICELabel" runat="server" Text='<%# Bind("FINALTICKETPRICE") %>' />
                    <br />
                    BOOKINGID:
                    <asp:Label ID="BOOKINGIDLabel" runat="server" Text='<%# Bind("BOOKINGID") %>' />
                    <br />
                    SEATID:
                    <asp:Label ID="SEATIDLabel" runat="server" Text='<%# Bind("SEATID") %>' />
                    <br />
                    <asp:LinkButton ID="NewButton" runat="server" CommandName="New" Text="New" CausesValidation="False" />
                    <asp:LinkButton ID="EditButton" runat="server" CommandName="Edit" Text="Edit" CausesValidation="False" />
                    <asp:LinkButton ID="DeleteButton" runat="server" CommandName="Delete" Text="Delete" CausesValidation="False" OnClientClick="return confirm('Delete this record?');" />
                </ItemTemplate>
            </asp:FormView>

            <asp:GridView ID="GridView1" runat="server" DataSourceID="SqlDataSource1" DataKeyNames="TICKETID" AutoGenerateColumns="False" AllowPaging="True" AllowSorting="True">
                <Columns>
                    <asp:CommandField ShowSelectButton="True" />
                    <asp:BoundField DataField="TICKETID" HeaderText="TICKETID" ReadOnly="True" SortExpression="TICKETID" />
                    <asp:BoundField DataField="SEATSTATUS" HeaderText="SEATSTATUS" SortExpression="SEATSTATUS" />
                    <asp:BoundField DataField="BASETICKETPRICE" HeaderText="BASETICKETPRICE" SortExpression="BASETICKETPRICE" />
                    <asp:BoundField DataField="FINALTICKETPRICE" HeaderText="FINALTICKETPRICE" SortExpression="FINALTICKETPRICE" />
                    <asp:BoundField DataField="BOOKINGID" HeaderText="BOOKINGID" SortExpression="BOOKINGID" />
                    <asp:BoundField DataField="SEATID" HeaderText="SEATID" SortExpression="SEATID" />
                </Columns>
            </asp:GridView>

            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                SelectCommand="SELECT * FROM &quot;TICKET&quot;"
                InsertCommand="INSERT INTO &quot;TICKET&quot; (&quot;TICKETID&quot;, &quot;SEATSTATUS&quot;, &quot;BASETICKETPRICE&quot;, &quot;FINALTICKETPRICE&quot;, &quot;BOOKINGID&quot;, &quot;SEATID&quot;) VALUES ((SELECT NVL(MAX(&quot;TICKETID&quot;),0)+1 FROM &quot;TICKET&quot;), :SEATSTATUS, :BASETICKETPRICE, :FINALTICKETPRICE, :BOOKINGID, :SEATID)"
                UpdateCommand="UPDATE &quot;TICKET&quot; SET &quot;SEATSTATUS&quot;=:SEATSTATUS, &quot;BASETICKETPRICE&quot;=:BASETICKETPRICE, &quot;FINALTICKETPRICE&quot;=:FINALTICKETPRICE, &quot;BOOKINGID&quot;=:BOOKINGID, &quot;SEATID&quot;=:SEATID WHERE &quot;TICKETID&quot;=:TICKETID"
                DeleteCommand="DELETE FROM &quot;TICKET&quot; WHERE &quot;TICKETID&quot;=:TICKETID">
                <InsertParameters>
                    <asp:Parameter Name="SEATSTATUS" Type="String" />
                    <asp:Parameter Name="BASETICKETPRICE" Type="Decimal" />
                    <asp:Parameter Name="FINALTICKETPRICE" Type="Decimal" />
                    <asp:Parameter Name="BOOKINGID" Type="Int32" />
                    <asp:Parameter Name="SEATID" Type="Int32" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="SEATSTATUS" Type="String" />
                    <asp:Parameter Name="BASETICKETPRICE" Type="Decimal" />
                    <asp:Parameter Name="FINALTICKETPRICE" Type="Decimal" />
                    <asp:Parameter Name="BOOKINGID" Type="Int32" />
                    <asp:Parameter Name="SEATID" Type="Int32" />
                    <asp:Parameter Name="TICKETID" Type="Int32" />
                </UpdateParameters>
                <DeleteParameters>
                    <asp:Parameter Name="TICKETID" Type="Int32" />
                </DeleteParameters>
            </asp:SqlDataSource>

            <asp:SqlDataSource ID="SqlBookings" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                SelectCommand="SELECT &quot;BOOKINGID&quot; FROM &quot;BOOKING&quot; ORDER BY &quot;BOOKINGID&quot;" />

            <asp:SqlDataSource ID="SqlSeats" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                SelectCommand="SELECT &quot;SEATID&quot; FROM &quot;SEAT&quot; ORDER BY &quot;SEATID&quot;" />
        </div>
    </form>
</body>
</html>