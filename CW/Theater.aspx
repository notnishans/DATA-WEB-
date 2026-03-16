<%@ Page Title="Theater" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Theater.aspx.cs" Inherits="CW.Theater" %>

<asp:Content ID="TheaterContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="soft-card">
        <h3>Theater Details</h3>
            <asp:FormView ID="FormView1" runat="server" AllowPaging="True" DataKeyNames="THEATERID" DataSourceID="SqlDataSource1" DefaultMode="ReadOnly">
                <EditItemTemplate>
                    THEATERID:
                    <asp:Label ID="THEATERIDLabel1" runat="server" Text='<%# Eval("THEATERID") %>' />
                    <br />
                    THEATERNAME:
                    <asp:TextBox ID="THEATERNAMETextBox" runat="server" Text='<%# Bind("THEATERNAME") %>' />
                    <asp:RequiredFieldValidator ID="THEATERNAMERequiredEdit" runat="server" ControlToValidate="THEATERNAMETextBox" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    THEATERLOCATION:
                    <asp:TextBox ID="THEATERLOCATIONTextBox" runat="server" Text='<%# Bind("THEATERLOCATION") %>' />
                    <asp:RequiredFieldValidator ID="THEATERLOCATIONRequiredEdit" runat="server" ControlToValidate="THEATERLOCATIONTextBox" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="Update" />
                    &nbsp;<asp:LinkButton ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" />
                </EditItemTemplate>
                <InsertItemTemplate>
                    THEATERID:
                    <asp:Label ID="THEATERIDAutoLabel" runat="server" Text="(Auto-generated)" />
                    <br />
                    THEATERNAME:
                    <asp:TextBox ID="THEATERNAMETextBox" runat="server" Text='<%# Bind("THEATERNAME") %>' />
                    <asp:RequiredFieldValidator ID="THEATERNAMERequiredInsert" runat="server" ControlToValidate="THEATERNAMETextBox" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    THEATERLOCATION:
                    <asp:TextBox ID="THEATERLOCATIONTextBox" runat="server" Text='<%# Bind("THEATERLOCATION") %>' />
                    <asp:RequiredFieldValidator ID="THEATERLOCATIONRequiredInsert" runat="server" ControlToValidate="THEATERLOCATIONTextBox" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Insert" />
                    &nbsp;<asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" />
                </InsertItemTemplate>
                <ItemTemplate>
                    THEATERID:
                    <asp:Label ID="THEATERIDLabel" runat="server" Text='<%# Eval("THEATERID") %>' />
                    <br />
                    THEATERNAME:
                    <asp:Label ID="THEATERNAMELabel" runat="server" Text='<%# Bind("THEATERNAME") %>' />
                    <br />
                    THEATERLOCATION:
                    <asp:Label ID="THEATERLOCATIONLabel" runat="server" Text='<%# Bind("THEATERLOCATION") %>' />
                    <br />
                    <asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="New" />
                    &nbsp;<asp:LinkButton ID="EditButton" runat="server" CausesValidation="False" CommandName="Edit" Text="Edit" />
                    &nbsp;<asp:LinkButton ID="DeleteButton" runat="server" CausesValidation="False" OnClientClick="return confirm('Delete checked rows?');" OnClick="DeleteSelectedButton_Click" Text="Delete" />

                </ItemTemplate>
            </asp:FormView>
            <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="THEATERID" DataSourceID="SqlDataSource1">
                <Columns>
                    <asp:TemplateField HeaderText="Delete">
                        <ItemTemplate>
                            <asp:CheckBox ID="DeleteCheckBox" runat="server" />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:CommandField ShowSelectButton="True" />
                    <asp:BoundField DataField="THEATERID" HeaderText="THEATERID" ReadOnly="True" SortExpression="THEATERID" />
                    <asp:BoundField DataField="THEATERNAME" HeaderText="THEATERNAME" SortExpression="THEATERNAME" />
                    <asp:BoundField DataField="THEATERLOCATION" HeaderText="THEATERLOCATION" SortExpression="THEATERLOCATION" />
                </Columns>
            </asp:GridView>
            <asp:Button ID="DeleteSelectedButton" runat="server" Text="Delete Checked" CausesValidation="False" OnClick="DeleteSelectedButton_Click" />
            <asp:Label ID="DeleteStatusLabel" runat="server" />
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString2 %>" ProviderName="<%$ ConnectionStrings:ConnectionString2.ProviderName %>" SelectCommand="SELECT * FROM &quot;THEATER&quot;"
                InsertCommand="INSERT INTO &quot;THEATER&quot; (&quot;THEATERID&quot;, &quot;THEATERNAME&quot;, &quot;THEATERLOCATION&quot;) VALUES ((SELECT NVL(MAX(&quot;THEATERID&quot;),0)+1 FROM &quot;THEATER&quot;), :THEATERNAME, :THEATERLOCATION)"
                UpdateCommand="UPDATE &quot;THEATER&quot; SET &quot;THEATERNAME&quot;=:THEATERNAME, &quot;THEATERLOCATION&quot;=:THEATERLOCATION WHERE &quot;THEATERID&quot;=:THEATERID"
                DeleteCommand="DELETE FROM &quot;THEATER&quot; WHERE &quot;THEATERID&quot;=:THEATERID">
                <InsertParameters>
                    <asp:Parameter Name="THEATERNAME" Type="String" />
                    <asp:Parameter Name="THEATERLOCATION" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="THEATERNAME" Type="String" />
                    <asp:Parameter Name="THEATERLOCATION" Type="String" />
                    <asp:Parameter Name="THEATERID" Type="Int32" />
                </UpdateParameters>
                <DeleteParameters>
                    <asp:Parameter Name="THEATERID" Type="Int32" />
                </DeleteParameters>
            </asp:SqlDataSource>
    </div>
</asp:Content>
