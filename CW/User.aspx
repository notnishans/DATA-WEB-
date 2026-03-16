<%@ Page Language="C#" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User Details</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h3>User Details</h3>
            <asp:FormView ID="FormView1" runat="server" DataSourceID="SqlDataSource1" DataKeyNames="USERID" DefaultMode="ReadOnly">
                <EditItemTemplate>
                    USERID:
                    <asp:Label ID="USERIDLabel1" runat="server" Text='<%# Eval("USERID") %>' />
                    <br />
                    USERNAME:
                    <asp:TextBox ID="USERNAMETextBox" runat="server" Text='<%# Bind("USERNAME") %>' />
                    <asp:RequiredFieldValidator ID="USERNAMERequiredEdit" runat="server" ControlToValidate="USERNAMETextBox" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    USERCONTACT:
                    <asp:TextBox ID="USERCONTACTTextBox" runat="server" Text='<%# Bind("USERCONTACT") %>' />
                    <asp:RequiredFieldValidator ID="USERCONTACTRequiredEdit" runat="server" ControlToValidate="USERCONTACTTextBox" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    <asp:LinkButton ID="UpdateButton" runat="server" CommandName="Update" Text="Update" CausesValidation="True" />
                    <asp:LinkButton ID="UpdateCancelButton" runat="server" CommandName="Cancel" Text="Cancel" CausesValidation="False" />
                </EditItemTemplate>
                <InsertItemTemplate>
                    USERID:
                    <asp:Label ID="USERIDAutoLabel" runat="server" Text="(Auto-generated)" />
                    <br />
                    USERNAME:
                    <asp:TextBox ID="USERNAMETextBox" runat="server" Text='<%# Bind("USERNAME") %>' />
                    <asp:RequiredFieldValidator ID="USERNAMERequiredInsert" runat="server" ControlToValidate="USERNAMETextBox" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    USERCONTACT:
                    <asp:TextBox ID="USERCONTACTTextBox" runat="server" Text='<%# Bind("USERCONTACT") %>' />
                    <asp:RequiredFieldValidator ID="USERCONTACTRequiredInsert" runat="server" ControlToValidate="USERCONTACTTextBox" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    <asp:LinkButton ID="InsertButton" runat="server" CommandName="Insert" Text="Insert" CausesValidation="True" />
                    <asp:LinkButton ID="InsertCancelButton" runat="server" CommandName="Cancel" Text="Cancel" CausesValidation="False" />
                </InsertItemTemplate>
                <ItemTemplate>
                    USERID:
                    <asp:Label ID="USERIDLabel" runat="server" Text='<%# Eval("USERID") %>' />
                    <br />
                    USERNAME:
                    <asp:Label ID="USERNAMELabel" runat="server" Text='<%# Bind("USERNAME") %>' />
                    <br />
                    USERCONTACT:
                    <asp:Label ID="USERCONTACTLabel" runat="server" Text='<%# Bind("USERCONTACT") %>' />
                    <br />
                    <asp:LinkButton ID="NewButton" runat="server" CommandName="New" Text="New" CausesValidation="False" />
                    <asp:LinkButton ID="EditButton" runat="server" CommandName="Edit" Text="Edit" CausesValidation="False" />
                    <asp:LinkButton ID="DeleteButton" runat="server" CommandName="Delete" Text="Delete" CausesValidation="False" OnClientClick="return confirm('Delete this record?');" />
                </ItemTemplate>
            </asp:FormView>

            <asp:GridView ID="GridView1" runat="server" DataSourceID="SqlDataSource1" DataKeyNames="USERID" AutoGenerateColumns="False" AllowPaging="True" AllowSorting="True">
                <Columns>
                    <asp:CommandField ShowSelectButton="True" />
                    <asp:BoundField DataField="USERID" HeaderText="USERID" ReadOnly="True" SortExpression="USERID" />
                    <asp:BoundField DataField="USERNAME" HeaderText="USERNAME" SortExpression="USERNAME" />
                    <asp:BoundField DataField="USERCONTACT" HeaderText="USERCONTACT" SortExpression="USERCONTACT" />
                </Columns>
            </asp:GridView>

            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                SelectCommand="SELECT * FROM &quot;USER_ACCOUNT&quot;"
                InsertCommand="INSERT INTO &quot;USER_ACCOUNT&quot; (&quot;USERID&quot;, &quot;USERNAME&quot;, &quot;USERCONTACT&quot;) VALUES ((SELECT NVL(MAX(&quot;USERID&quot;),0)+1 FROM &quot;USER_ACCOUNT&quot;), :USERNAME, :USERCONTACT)"
                UpdateCommand="UPDATE &quot;USER_ACCOUNT&quot; SET &quot;USERNAME&quot;=:USERNAME, &quot;USERCONTACT&quot;=:USERCONTACT WHERE &quot;USERID&quot;=:USERID"
                DeleteCommand="DELETE FROM &quot;USER_ACCOUNT&quot; WHERE &quot;USERID&quot;=:USERID">
                <InsertParameters>
                    <asp:Parameter Name="USERNAME" Type="String" />
                    <asp:Parameter Name="USERCONTACT" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="USERNAME" Type="String" />
                    <asp:Parameter Name="USERCONTACT" Type="String" />
                    <asp:Parameter Name="USERID" Type="Int32" />
                </UpdateParameters>
                <DeleteParameters>
                    <asp:Parameter Name="USERID" Type="Int32" />
                </DeleteParameters>
            </asp:SqlDataSource>
        </div>
    </form>
</body>
</html>