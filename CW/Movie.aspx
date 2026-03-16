<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Movie.aspx.cs" Inherits="CW.Movie" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>

<body>
    <form id="form1" runat="server">
        <div>
            <asp:FormView ID="FormView1" runat="server" AllowPaging="True" DataKeyNames="MOVIEID" DataSourceID="SqlDataSource1" DefaultMode="ReadOnly">
                <EditItemTemplate>
                    MOVIEID:
                    <asp:Label ID="MOVIEIDLabel1" runat="server" Text='<%# Eval("MOVIEID") %>' />
                    <br />
                    MOVIETITLE:
                    <asp:TextBox ID="MOVIETITLETextBox" runat="server" Text='<%# Bind("MOVIETITLE") %>' />
                    <asp:RequiredFieldValidator ID="MOVIETITLERequiredEdit" runat="server" ControlToValidate="MOVIETITLETextBox" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    MOVIELANGUAGE:
                    <asp:TextBox ID="MOVIELANGUAGETextBox" runat="server" Text='<%# Bind("MOVIELANGUAGE") %>' />
                    <asp:RequiredFieldValidator ID="MOVIELANGUAGERequiredEdit" runat="server" ControlToValidate="MOVIELANGUAGETextBox" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    MOVIEDURATION:
                    <asp:TextBox ID="MOVIEDURATIONTextBox" runat="server" Text='<%# Bind("MOVIEDURATION") %>' />
                    <asp:RequiredFieldValidator ID="MOVIEDURATIONRequiredEdit" runat="server" ControlToValidate="MOVIEDURATIONTextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="MOVIEDURATIONTypeEdit" runat="server" ControlToValidate="MOVIEDURATIONTextBox" Operator="DataTypeCheck" Type="Integer" ErrorMessage="(number)" Display="Dynamic" />
                    <br />
                    RELEASEDATE:
                    <asp:TextBox ID="RELEASEDATETextBox" runat="server" Text='<%# Bind("RELEASEDATE") %>' />
                    <asp:RequiredFieldValidator ID="RELEASEDATERequiredEdit" runat="server" ControlToValidate="RELEASEDATETextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="RELEASEDATETypeEdit" runat="server" ControlToValidate="RELEASEDATETextBox" Operator="DataTypeCheck" Type="Date" ErrorMessage="(date)" Display="Dynamic" />
                    <br />
                    <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="Update" />
                    &nbsp;<asp:LinkButton ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" />
                </EditItemTemplate>
                <InsertItemTemplate>
                    MOVIEID:
                    <asp:Label ID="MOVIEIDAutoLabel" runat="server" Text="(Auto-generated)" />
                    <br />
                    MOVIETITLE:
                    <asp:TextBox ID="MOVIETITLETextBox" runat="server" Text='<%# Bind("MOVIETITLE") %>' />
                    <asp:RequiredFieldValidator ID="MOVIETITLERequiredInsert" runat="server" ControlToValidate="MOVIETITLETextBox" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    MOVIELANGUAGE:
                    <asp:TextBox ID="MOVIELANGUAGETextBox" runat="server" Text='<%# Bind("MOVIELANGUAGE") %>' />
                    <asp:RequiredFieldValidator ID="MOVIELANGUAGERequiredInsert" runat="server" ControlToValidate="MOVIELANGUAGETextBox" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    MOVIEDURATION:
                    <asp:TextBox ID="MOVIEDURATIONTextBox" runat="server" Text='<%# Bind("MOVIEDURATION") %>' />
                    <asp:RequiredFieldValidator ID="MOVIEDURATIONRequiredInsert" runat="server" ControlToValidate="MOVIEDURATIONTextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="MOVIEDURATIONTypeInsert" runat="server" ControlToValidate="MOVIEDURATIONTextBox" Operator="DataTypeCheck" Type="Integer" ErrorMessage="(number)" Display="Dynamic" />
                    <br />
                    RELEASEDATE:
                    <asp:TextBox ID="RELEASEDATETextBox" runat="server" Text='<%# Bind("RELEASEDATE") %>' />
                    <asp:RequiredFieldValidator ID="RELEASEDATERequiredInsert" runat="server" ControlToValidate="RELEASEDATETextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="RELEASEDATETypeInsert" runat="server" ControlToValidate="RELEASEDATETextBox" Operator="DataTypeCheck" Type="Date" ErrorMessage="(date)" Display="Dynamic" />
                    <br />
                    <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Insert" />
                    &nbsp;<asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" />
                </InsertItemTemplate>
                <ItemTemplate>
                    MOVIEID:
                    <asp:Label ID="MOVIEIDLabel" runat="server" Text='<%# Eval("MOVIEID") %>' />
                    <br />
                    MOVIETITLE:
                    <asp:Label ID="MOVIETITLELabel" runat="server" Text='<%# Bind("MOVIETITLE") %>' />
                    <br />
                    MOVIELANGUAGE:
                    <asp:Label ID="MOVIELANGUAGELabel" runat="server" Text='<%# Bind("MOVIELANGUAGE") %>' />
                    <br />
                    MOVIEDURATION:
                    <asp:Label ID="MOVIEDURATIONLabel" runat="server" Text='<%# Bind("MOVIEDURATION") %>' />
                    <br />
                    RELEASEDATE:
                    <asp:Label ID="RELEASEDATELabel" runat="server" Text='<%# Bind("RELEASEDATE") %>' />
                    <br />
                    <asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="New" />
                    &nbsp;<asp:LinkButton ID="EditButton" runat="server" CausesValidation="False" CommandName="Edit" Text="Edit" />
                    &nbsp;<asp:LinkButton ID="DeleteButton" runat="server" CausesValidation="False" OnClientClick="return confirm('Delete checked rows?');" OnClick="DeleteSelectedButton_Click" Text="Delete" />

                </ItemTemplate>
            </asp:FormView>
            <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="MOVIEID" DataSourceID="SqlDataSource1">
                <Columns>
                    <asp:TemplateField HeaderText="Delete">
                        <ItemTemplate>
                            <asp:CheckBox ID="DeleteCheckBox" runat="server" />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:CommandField ShowSelectButton="True" />
                    <asp:BoundField DataField="MOVIEID" HeaderText="MOVIEID" ReadOnly="True" SortExpression="MOVIEID" />
                    <asp:BoundField DataField="MOVIETITLE" HeaderText="MOVIETITLE" SortExpression="MOVIETITLE" />
                    <asp:BoundField DataField="MOVIELANGUAGE" HeaderText="MOVIELANGUAGE" SortExpression="MOVIELANGUAGE" />
                    <asp:BoundField DataField="MOVIEDURATION" HeaderText="MOVIEDURATION" SortExpression="MOVIEDURATION" />
                    <asp:BoundField DataField="RELEASEDATE" HeaderText="RELEASEDATE" SortExpression="RELEASEDATE" />
                </Columns>
            </asp:GridView>
            <asp:Button ID="DeleteSelectedButton" runat="server" Text="Delete Checked" CausesValidation="False" OnClick="DeleteSelectedButton_Click" />
            <asp:Label ID="DeleteStatusLabel" runat="server" />
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT * FROM &quot;MOVIE&quot;"
                InsertCommand="INSERT INTO &quot;MOVIE&quot; (&quot;MOVIEID&quot;, &quot;MOVIETITLE&quot;, &quot;MOVIELANGUAGE&quot;, &quot;MOVIEDURATION&quot;, &quot;RELEASEDATE&quot;) VALUES ((SELECT NVL(MAX(&quot;MOVIEID&quot;),0)+1 FROM &quot;MOVIE&quot;), :MOVIETITLE, :MOVIELANGUAGE, :MOVIEDURATION, :RELEASEDATE)"
                UpdateCommand="UPDATE &quot;MOVIE&quot; SET &quot;MOVIETITLE&quot;=:MOVIETITLE, &quot;MOVIELANGUAGE&quot;=:MOVIELANGUAGE, &quot;MOVIEDURATION&quot;=:MOVIEDURATION, &quot;RELEASEDATE&quot;=:RELEASEDATE WHERE &quot;MOVIEID&quot;=:MOVIEID"
                DeleteCommand="DELETE FROM &quot;MOVIE&quot; WHERE &quot;MOVIEID&quot;=:MOVIEID">
                <InsertParameters>
                    <asp:Parameter Name="MOVIETITLE" Type="String" />
                    <asp:Parameter Name="MOVIELANGUAGE" Type="String" />
                    <asp:Parameter Name="MOVIEDURATION" Type="Int32" />
                    <asp:Parameter Name="RELEASEDATE" Type="DateTime" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="MOVIETITLE" Type="String" />
                    <asp:Parameter Name="MOVIELANGUAGE" Type="String" />
                    <asp:Parameter Name="MOVIEDURATION" Type="Int32" />
                    <asp:Parameter Name="RELEASEDATE" Type="DateTime" />
                    <asp:Parameter Name="MOVIEID" Type="Int32" />
                </UpdateParameters>
                <DeleteParameters>
                    <asp:Parameter Name="MOVIEID" Type="Int32" />
                </DeleteParameters>
            </asp:SqlDataSource>
        </div>
    </form>
</body>
</html>
