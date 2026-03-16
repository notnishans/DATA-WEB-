<%@ Page Language="C#" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Booking Details</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h3>Booking Details</h3>
            <asp:FormView ID="FormView1" runat="server" DataSourceID="SqlDataSource1" DataKeyNames="BOOKINGID" DefaultMode="ReadOnly">
                <EditItemTemplate>
                    BOOKINGID:
                    <asp:Label ID="BOOKINGIDLabel1" runat="server" Text='<%# Eval("BOOKINGID") %>' />
                    <br />
                    BOOKINGDATETIME:
                    <asp:TextBox ID="BOOKINGDATETIMETextBox" runat="server" Text='<%# Bind("BOOKINGDATETIME") %>' />
                    <asp:RequiredFieldValidator ID="BOOKINGDATETIMERequiredEdit" runat="server" ControlToValidate="BOOKINGDATETIMETextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="BOOKINGDATETIMETypeEdit" runat="server" ControlToValidate="BOOKINGDATETIMETextBox" Operator="DataTypeCheck" Type="Date" ErrorMessage="(date)" Display="Dynamic" />
                    <br />
                    BOOKINGTYPE:
                    <asp:TextBox ID="BOOKINGTYPETextBox" runat="server" Text='<%# Bind("BOOKINGTYPE") %>' />
                    <asp:RequiredFieldValidator ID="BOOKINGTYPERequiredEdit" runat="server" ControlToValidate="BOOKINGTYPETextBox" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    BOOKINGSTATUS:
                    <asp:TextBox ID="BOOKINGSTATUSTextBox" runat="server" Text='<%# Bind("BOOKINGSTATUS") %>' />
                    <asp:RequiredFieldValidator ID="BOOKINGSTATUSRequiredEdit" runat="server" ControlToValidate="BOOKINGSTATUSTextBox" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    USERID:
                    <asp:DropDownList ID="USERIDDropDownList" runat="server" DataSourceID="SqlUsers" DataTextField="USERNAME" DataValueField="USERID" SelectedValue='<%# Bind("USERID") %>' />
                    <asp:RequiredFieldValidator ID="USERIDRequiredEdit" runat="server" ControlToValidate="USERIDDropDownList" InitialValue="" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    SHOWID:
                    <asp:DropDownList ID="SHOWIDDropDownList" runat="server" DataSourceID="SqlShows" DataTextField="SHOWID" DataValueField="SHOWID" SelectedValue='<%# Bind("SHOWID") %>' />
                    <asp:RequiredFieldValidator ID="SHOWIDRequiredEdit" runat="server" ControlToValidate="SHOWIDDropDownList" InitialValue="" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    <asp:LinkButton ID="UpdateButton" runat="server" CommandName="Update" Text="Update" CausesValidation="True" />
                    <asp:LinkButton ID="UpdateCancelButton" runat="server" CommandName="Cancel" Text="Cancel" CausesValidation="False" />
                </EditItemTemplate>
                <InsertItemTemplate>
                    BOOKINGID:
                    <asp:Label ID="BOOKINGIDAutoLabel" runat="server" Text="(Auto-generated)" />
                    <br />
                    BOOKINGDATETIME:
                    <asp:TextBox ID="BOOKINGDATETIMETextBox" runat="server" Text='<%# Bind("BOOKINGDATETIME") %>' />
                    <asp:RequiredFieldValidator ID="BOOKINGDATETIMERequiredInsert" runat="server" ControlToValidate="BOOKINGDATETIMETextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="BOOKINGDATETIMETypeInsert" runat="server" ControlToValidate="BOOKINGDATETIMETextBox" Operator="DataTypeCheck" Type="Date" ErrorMessage="(date)" Display="Dynamic" />
                    <br />
                    BOOKINGTYPE:
                    <asp:TextBox ID="BOOKINGTYPETextBox" runat="server" Text='<%# Bind("BOOKINGTYPE") %>' />
                    <asp:RequiredFieldValidator ID="BOOKINGTYPERequiredInsert" runat="server" ControlToValidate="BOOKINGTYPETextBox" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    BOOKINGSTATUS:
                    <asp:TextBox ID="BOOKINGSTATUSTextBox" runat="server" Text='<%# Bind("BOOKINGSTATUS") %>' />
                    <asp:RequiredFieldValidator ID="BOOKINGSTATUSRequiredInsert" runat="server" ControlToValidate="BOOKINGSTATUSTextBox" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    USERID:
                    <asp:DropDownList ID="USERIDDropDownList" runat="server" DataSourceID="SqlUsers" DataTextField="USERNAME" DataValueField="USERID" SelectedValue='<%# Bind("USERID") %>' />
                    <asp:RequiredFieldValidator ID="USERIDRequiredInsert" runat="server" ControlToValidate="USERIDDropDownList" InitialValue="" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    SHOWID:
                    <asp:DropDownList ID="SHOWIDDropDownList" runat="server" DataSourceID="SqlShows" DataTextField="SHOWID" DataValueField="SHOWID" SelectedValue='<%# Bind("SHOWID") %>' />
                    <asp:RequiredFieldValidator ID="SHOWIDRequiredInsert" runat="server" ControlToValidate="SHOWIDDropDownList" InitialValue="" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    <asp:LinkButton ID="InsertButton" runat="server" CommandName="Insert" Text="Insert" CausesValidation="True" />
                    <asp:LinkButton ID="InsertCancelButton" runat="server" CommandName="Cancel" Text="Cancel" CausesValidation="False" />
                </InsertItemTemplate>
                <ItemTemplate>
                    BOOKINGID:
                    <asp:Label ID="BOOKINGIDLabel" runat="server" Text='<%# Eval("BOOKINGID") %>' />
                    <br />
                    BOOKINGDATETIME:
                    <asp:Label ID="BOOKINGDATETIMELabel" runat="server" Text='<%# Bind("BOOKINGDATETIME") %>' />
                    <br />
                    BOOKINGTYPE:
                    <asp:Label ID="BOOKINGTYPELabel" runat="server" Text='<%# Bind("BOOKINGTYPE") %>' />
                    <br />
                    BOOKINGSTATUS:
                    <asp:Label ID="BOOKINGSTATUSLabel" runat="server" Text='<%# Bind("BOOKINGSTATUS") %>' />
                    <br />
                    USERID:
                    <asp:Label ID="USERIDLabel" runat="server" Text='<%# Bind("USERID") %>' />
                    <br />
                    SHOWID:
                    <asp:Label ID="SHOWIDLabel" runat="server" Text='<%# Bind("SHOWID") %>' />
                    <br />
                    <asp:LinkButton ID="NewButton" runat="server" CommandName="New" Text="New" CausesValidation="False" />
                    <asp:LinkButton ID="EditButton" runat="server" CommandName="Edit" Text="Edit" CausesValidation="False" />
                    <asp:LinkButton ID="DeleteButton" runat="server" CommandName="Delete" Text="Delete" CausesValidation="False" OnClientClick="return confirm('Delete this record?');" />
                </ItemTemplate>
            </asp:FormView>

            <asp:GridView ID="GridView1" runat="server" DataSourceID="SqlDataSource1" DataKeyNames="BOOKINGID" AutoGenerateColumns="False" AllowPaging="True" AllowSorting="True">
                <Columns>
                    <asp:CommandField ShowSelectButton="True" />
                    <asp:BoundField DataField="BOOKINGID" HeaderText="BOOKINGID" ReadOnly="True" SortExpression="BOOKINGID" />
                    <asp:BoundField DataField="BOOKINGDATETIME" HeaderText="BOOKINGDATETIME" SortExpression="BOOKINGDATETIME" />
                    <asp:BoundField DataField="BOOKINGTYPE" HeaderText="BOOKINGTYPE" SortExpression="BOOKINGTYPE" />
                    <asp:BoundField DataField="BOOKINGSTATUS" HeaderText="BOOKINGSTATUS" SortExpression="BOOKINGSTATUS" />
                    <asp:BoundField DataField="USERID" HeaderText="USERID" SortExpression="USERID" />
                    <asp:BoundField DataField="SHOWID" HeaderText="SHOWID" SortExpression="SHOWID" />
                </Columns>
            </asp:GridView>

            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                SelectCommand="SELECT * FROM &quot;BOOKING&quot;"
                InsertCommand="INSERT INTO &quot;BOOKING&quot; (&quot;BOOKINGID&quot;, &quot;BOOKINGDATETIME&quot;, &quot;BOOKINGTYPE&quot;, &quot;BOOKINGSTATUS&quot;, &quot;USERID&quot;, &quot;SHOWID&quot;) VALUES ((SELECT NVL(MAX(&quot;BOOKINGID&quot;),0)+1 FROM &quot;BOOKING&quot;), :BOOKINGDATETIME, :BOOKINGTYPE, :BOOKINGSTATUS, :USERID, :SHOWID)"
                UpdateCommand="UPDATE &quot;BOOKING&quot; SET &quot;BOOKINGDATETIME&quot;=:BOOKINGDATETIME, &quot;BOOKINGTYPE&quot;=:BOOKINGTYPE, &quot;BOOKINGSTATUS&quot;=:BOOKINGSTATUS, &quot;USERID&quot;=:USERID, &quot;SHOWID&quot;=:SHOWID WHERE &quot;BOOKINGID&quot;=:BOOKINGID"
                DeleteCommand="DELETE FROM &quot;BOOKING&quot; WHERE &quot;BOOKINGID&quot;=:BOOKINGID">
                <InsertParameters>
                    <asp:Parameter Name="BOOKINGDATETIME" Type="DateTime" />
                    <asp:Parameter Name="BOOKINGTYPE" Type="String" />
                    <asp:Parameter Name="BOOKINGSTATUS" Type="String" />
                    <asp:Parameter Name="USERID" Type="Int32" />
                    <asp:Parameter Name="SHOWID" Type="Int32" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="BOOKINGDATETIME" Type="DateTime" />
                    <asp:Parameter Name="BOOKINGTYPE" Type="String" />
                    <asp:Parameter Name="BOOKINGSTATUS" Type="String" />
                    <asp:Parameter Name="USERID" Type="Int32" />
                    <asp:Parameter Name="SHOWID" Type="Int32" />
                    <asp:Parameter Name="BOOKINGID" Type="Int32" />
                </UpdateParameters>
                <DeleteParameters>
                    <asp:Parameter Name="BOOKINGID" Type="Int32" />
                </DeleteParameters>
            </asp:SqlDataSource>

            <asp:SqlDataSource ID="SqlUsers" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                SelectCommand="SELECT &quot;USERID&quot;, &quot;USERNAME&quot; FROM &quot;USER_ACCOUNT&quot; ORDER BY &quot;USERID&quot;" />

            <asp:SqlDataSource ID="SqlShows" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                SelectCommand="SELECT &quot;SHOWID&quot; FROM &quot;SHOW&quot; ORDER BY &quot;SHOWID&quot;" />
        </div>
    </form>
</body>
</html>