<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="hall.aspx.cs" Inherits="CW.hall" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:FormView ID="FormView1" runat="server" AllowPaging="True" DataKeyNames="HALLID" DataSourceID="SqlDataSource1" DefaultMode="ReadOnly">
                <EditItemTemplate>
                    HALLID:
                    <asp:Label ID="HALLIDLabel1" runat="server" Text='<%# Eval("HALLID") %>' />
                    <br />
                    HALLNUMBER:
                    <asp:TextBox ID="HALLNUMBERTextBox" runat="server" Text='<%# Bind("HALLNUMBER") %>' />
                    <asp:RequiredFieldValidator ID="HALLNUMBERRequiredEdit" runat="server" ControlToValidate="HALLNUMBERTextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="HALLNUMBERTypeEdit" runat="server" ControlToValidate="HALLNUMBERTextBox" Operator="DataTypeCheck" Type="Integer" ErrorMessage="(number)" Display="Dynamic" />
                    <br />
                    HALLTYPE:
                    <asp:TextBox ID="HALLTYPETextBox" runat="server" Text='<%# Bind("HALLTYPE") %>' />
                    <asp:RequiredFieldValidator ID="HALLTYPERequiredEdit" runat="server" ControlToValidate="HALLTYPETextBox" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    HALLCAPACITY:
                    <asp:TextBox ID="HALLCAPACITYTextBox" runat="server" Text='<%# Bind("HALLCAPACITY") %>' />
                    <asp:RequiredFieldValidator ID="HALLCAPACITYRequiredEdit" runat="server" ControlToValidate="HALLCAPACITYTextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="HALLCAPACITYTypeEdit" runat="server" ControlToValidate="HALLCAPACITYTextBox" Operator="DataTypeCheck" Type="Integer" ErrorMessage="(number)" Display="Dynamic" />
                    <br />
                    THEATERID:
                    <asp:TextBox ID="THEATERIDTextBox" runat="server" Text='<%# Bind("THEATERID") %>' />
                    <asp:RequiredFieldValidator ID="THEATERIDRequiredEdit" runat="server" ControlToValidate="THEATERIDTextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="THEATERIDTypeEdit" runat="server" ControlToValidate="THEATERIDTextBox" Operator="DataTypeCheck" Type="Integer" ErrorMessage="(number)" Display="Dynamic" />
                    <br />
                    <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="Update" />
                    &nbsp;<asp:LinkButton ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" />
                </EditItemTemplate>
                <InsertItemTemplate>
                    HALLID:
                    <asp:Label ID="HALLIDAutoLabel" runat="server" Text="(Auto-generated)" />
                    <br />
                    HALLNUMBER:
                    <asp:TextBox ID="HALLNUMBERTextBox" runat="server" Text='<%# Bind("HALLNUMBER") %>' />
                    <asp:RequiredFieldValidator ID="HALLNUMBERRequiredInsert" runat="server" ControlToValidate="HALLNUMBERTextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="HALLNUMBERTypeInsert" runat="server" ControlToValidate="HALLNUMBERTextBox" Operator="DataTypeCheck" Type="Integer" ErrorMessage="(number)" Display="Dynamic" />
                    <br />
                    HALLTYPE:
                    <asp:TextBox ID="HALLTYPETextBox" runat="server" Text='<%# Bind("HALLTYPE") %>' />
                    <asp:RequiredFieldValidator ID="HALLTYPERequiredInsert" runat="server" ControlToValidate="HALLTYPETextBox" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    HALLCAPACITY:
                    <asp:TextBox ID="HALLCAPACITYTextBox" runat="server" Text='<%# Bind("HALLCAPACITY") %>' />
                    <asp:RequiredFieldValidator ID="HALLCAPACITYRequiredInsert" runat="server" ControlToValidate="HALLCAPACITYTextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="HALLCAPACITYTypeInsert" runat="server" ControlToValidate="HALLCAPACITYTextBox" Operator="DataTypeCheck" Type="Integer" ErrorMessage="(number)" Display="Dynamic" />
                    <br />
                    THEATERID:
                    <asp:TextBox ID="THEATERIDTextBox" runat="server" Text='<%# Bind("THEATERID") %>' />
                    <asp:RequiredFieldValidator ID="THEATERIDRequiredInsert" runat="server" ControlToValidate="THEATERIDTextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="THEATERIDTypeInsert" runat="server" ControlToValidate="THEATERIDTextBox" Operator="DataTypeCheck" Type="Integer" ErrorMessage="(number)" Display="Dynamic" />
                    <br />
                    <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Insert" />
                    &nbsp;<asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" />
                </InsertItemTemplate>
                <ItemTemplate>
                    HALLID:
                    <asp:Label ID="HALLIDLabel" runat="server" Text='<%# Eval("HALLID") %>' />
                    <br />
                    HALLNUMBER:
                    <asp:Label ID="HALLNUMBERLabel" runat="server" Text='<%# Bind("HALLNUMBER") %>' />
                    <br />
                    HALLTYPE:
                    <asp:Label ID="HALLTYPELabel" runat="server" Text='<%# Bind("HALLTYPE") %>' />
                    <br />
                    HALLCAPACITY:
                    <asp:Label ID="HALLCAPACITYLabel" runat="server" Text='<%# Bind("HALLCAPACITY") %>' />
                    <br />
                    THEATERID:
                    <asp:Label ID="THEATERIDLabel" runat="server" Text='<%# Bind("THEATERID") %>' />
                    <br />
                    <asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="New" />
                    &nbsp;<asp:LinkButton ID="EditButton" runat="server" CausesValidation="False" CommandName="Edit" Text="Edit" />
                    &nbsp;<asp:LinkButton ID="DeleteButton" runat="server" CausesValidation="False" OnClientClick="return confirm('Delete checked rows?');" OnClick="DeleteSelectedButton_Click" Text="Delete" />

                </ItemTemplate>
            </asp:FormView>
            <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="HALLID" DataSourceID="SqlDataSource1">
                <Columns>
                    <asp:TemplateField HeaderText="Delete">
                        <ItemTemplate>
                            <asp:CheckBox ID="DeleteCheckBox" runat="server" />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:CommandField ShowSelectButton="True" />
                    <asp:BoundField DataField="HALLID" HeaderText="HALLID" ReadOnly="True" SortExpression="HALLID" />
                    <asp:BoundField DataField="HALLNUMBER" HeaderText="HALLNUMBER" SortExpression="HALLNUMBER" />
                    <asp:BoundField DataField="HALLTYPE" HeaderText="HALLTYPE" SortExpression="HALLTYPE" />
                    <asp:BoundField DataField="HALLCAPACITY" HeaderText="HALLCAPACITY" SortExpression="HALLCAPACITY" />
                    <asp:BoundField DataField="THEATERID" HeaderText="THEATERID" SortExpression="THEATERID" />
                </Columns>
            </asp:GridView>
            <asp:Button ID="DeleteSelectedButton" runat="server" Text="Delete Checked" CausesValidation="False" OnClick="DeleteSelectedButton_Click" />
            <asp:Label ID="DeleteStatusLabel" runat="server" />
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString3 %>" ProviderName="<%$ ConnectionStrings:ConnectionString3.ProviderName %>" SelectCommand="SELECT * FROM &quot;HALL&quot;"
                InsertCommand="INSERT INTO &quot;HALL&quot; (&quot;HALLID&quot;, &quot;HALLNUMBER&quot;, &quot;HALLTYPE&quot;, &quot;HALLCAPACITY&quot;, &quot;THEATERID&quot;) VALUES ((SELECT NVL(MAX(&quot;HALLID&quot;),0)+1 FROM &quot;HALL&quot;), :HALLNUMBER, :HALLTYPE, :HALLCAPACITY, :THEATERID)"
                UpdateCommand="UPDATE &quot;HALL&quot; SET &quot;HALLNUMBER&quot;=:HALLNUMBER, &quot;HALLTYPE&quot;=:HALLTYPE, &quot;HALLCAPACITY&quot;=:HALLCAPACITY, &quot;THEATERID&quot;=:THEATERID WHERE &quot;HALLID&quot;=:HALLID"
                DeleteCommand="DELETE FROM &quot;HALL&quot; WHERE &quot;HALLID&quot;=:HALLID">
                <InsertParameters>
                    <asp:Parameter Name="HALLNUMBER" Type="Int32" />
                    <asp:Parameter Name="HALLTYPE" Type="String" />
                    <asp:Parameter Name="HALLCAPACITY" Type="Int32" />
                    <asp:Parameter Name="THEATERID" Type="Int32" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="HALLNUMBER" Type="Int32" />
                    <asp:Parameter Name="HALLTYPE" Type="String" />
                    <asp:Parameter Name="HALLCAPACITY" Type="Int32" />
                    <asp:Parameter Name="THEATERID" Type="Int32" />
                    <asp:Parameter Name="HALLID" Type="Int32" />
                </UpdateParameters>
                <DeleteParameters>
                    <asp:Parameter Name="HALLID" Type="Int32" />
                </DeleteParameters>
            </asp:SqlDataSource>
        </div>
    </form>
</body>
</html>
