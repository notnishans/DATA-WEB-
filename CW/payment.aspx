<%@ Page Title="Payment" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="payment.aspx.cs" Inherits="CW.payment" %>

<asp:Content ID="PaymentContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="soft-card">
        <h3>Payment Details</h3>
            <asp:FormView ID="FormView1" runat="server" AllowPaging="True" DataKeyNames="PAYMENTID" DataSourceID="SqlDataSource1" DefaultMode="ReadOnly">
                <EditItemTemplate>
                    PAYMENTID:
                    <asp:Label ID="PAYMENTIDLabel1" runat="server" Text='<%# Eval("PAYMENTID") %>' />
                    <br />
                    PAYMENTMETHOD:
                    <asp:TextBox ID="PAYMENTMETHODTextBox" runat="server" Text='<%# Bind("PAYMENTMETHOD") %>' />
                    <asp:RequiredFieldValidator ID="PAYMENTMETHODRequiredEdit" runat="server" ControlToValidate="PAYMENTMETHODTextBox" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    AMOUNTPAID:
                    <asp:TextBox ID="AMOUNTPAIDTextBox" runat="server" Text='<%# Bind("AMOUNTPAID") %>' />
                    <asp:RequiredFieldValidator ID="AMOUNTPAIDRequiredEdit" runat="server" ControlToValidate="AMOUNTPAIDTextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="AMOUNTPAIDTypeEdit" runat="server" ControlToValidate="AMOUNTPAIDTextBox" Operator="DataTypeCheck" Type="Double" ErrorMessage="(number)" Display="Dynamic" />
                    <br />
                    PAYMENTDATE:
                    <asp:TextBox ID="PAYMENTDATETextBox" runat="server" Text='<%# Bind("PAYMENTDATE") %>' />
                    <asp:RequiredFieldValidator ID="PAYMENTDATERequiredEdit" runat="server" ControlToValidate="PAYMENTDATETextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="PAYMENTDATETypeEdit" runat="server" ControlToValidate="PAYMENTDATETextBox" Operator="DataTypeCheck" Type="Date" ErrorMessage="(date)" Display="Dynamic" />
                    <br />
                    BOOKINGID:
                    <asp:TextBox ID="BOOKINGIDTextBox" runat="server" Text='<%# Bind("BOOKINGID") %>' />
                    <asp:RequiredFieldValidator ID="BOOKINGIDRequiredEdit" runat="server" ControlToValidate="BOOKINGIDTextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="BOOKINGIDTypeEdit" runat="server" ControlToValidate="BOOKINGIDTextBox" Operator="DataTypeCheck" Type="Integer" ErrorMessage="(number)" Display="Dynamic" />
                    <br />
                    <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="Update" />
                    &nbsp;<asp:LinkButton ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" />
                </EditItemTemplate>
                <InsertItemTemplate>
                    PAYMENTID:
                    <asp:Label ID="PAYMENTIDAutoLabel" runat="server" Text="(Auto-generated)" />
                    <br />
                    PAYMENTMETHOD:
                    <asp:TextBox ID="PAYMENTMETHODTextBox" runat="server" Text='<%# Bind("PAYMENTMETHOD") %>' />
                    <asp:RequiredFieldValidator ID="PAYMENTMETHODRequiredInsert" runat="server" ControlToValidate="PAYMENTMETHODTextBox" ErrorMessage="*" Display="Dynamic" />
                    <br />
                    AMOUNTPAID:
                    <asp:TextBox ID="AMOUNTPAIDTextBox" runat="server" Text='<%# Bind("AMOUNTPAID") %>' />
                    <asp:RequiredFieldValidator ID="AMOUNTPAIDRequiredInsert" runat="server" ControlToValidate="AMOUNTPAIDTextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="AMOUNTPAIDTypeInsert" runat="server" ControlToValidate="AMOUNTPAIDTextBox" Operator="DataTypeCheck" Type="Double" ErrorMessage="(number)" Display="Dynamic" />
                    <br />
                    PAYMENTDATE:
                    <asp:TextBox ID="PAYMENTDATETextBox" runat="server" Text='<%# Bind("PAYMENTDATE") %>' />
                    <asp:RequiredFieldValidator ID="PAYMENTDATERequiredInsert" runat="server" ControlToValidate="PAYMENTDATETextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="PAYMENTDATETypeInsert" runat="server" ControlToValidate="PAYMENTDATETextBox" Operator="DataTypeCheck" Type="Date" ErrorMessage="(date)" Display="Dynamic" />
                    <br />
                    BOOKINGID:
                    <asp:TextBox ID="BOOKINGIDTextBox" runat="server" Text='<%# Bind("BOOKINGID") %>' />
                    <asp:RequiredFieldValidator ID="BOOKINGIDRequiredInsert" runat="server" ControlToValidate="BOOKINGIDTextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="BOOKINGIDTypeInsert" runat="server" ControlToValidate="BOOKINGIDTextBox" Operator="DataTypeCheck" Type="Integer" ErrorMessage="(number)" Display="Dynamic" />
                    <br />
                    <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Insert" />
                    &nbsp;<asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" />
                </InsertItemTemplate>
                <ItemTemplate>
                    PAYMENTID:
                    <asp:Label ID="PAYMENTIDLabel" runat="server" Text='<%# Eval("PAYMENTID") %>' />
                    <br />
                    PAYMENTMETHOD:
                    <asp:Label ID="PAYMENTMETHODLabel" runat="server" Text='<%# Bind("PAYMENTMETHOD") %>' />
                    <br />
                    AMOUNTPAID:
                    <asp:Label ID="AMOUNTPAIDLabel" runat="server" Text='<%# Bind("AMOUNTPAID") %>' />
                    <br />
                    PAYMENTDATE:
                    <asp:Label ID="PAYMENTDATELabel" runat="server" Text='<%# Bind("PAYMENTDATE") %>' />
                    <br />
                    BOOKINGID:
                    <asp:Label ID="BOOKINGIDLabel" runat="server" Text='<%# Bind("BOOKINGID") %>' />
                    <br />
                    <asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="New" />
                    &nbsp;<asp:LinkButton ID="EditButton" runat="server" CausesValidation="False" CommandName="Edit" Text="Edit" />
                    &nbsp;<asp:LinkButton ID="DeleteButton" runat="server" CausesValidation="False" OnClientClick="return confirm('Delete checked rows?');" OnClick="DeleteSelectedButton_Click" Text="Delete" />

                </ItemTemplate>
            </asp:FormView>
            <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="PAYMENTID" DataSourceID="SqlDataSource1">
                <Columns>
                    <asp:TemplateField HeaderText="Delete">
                        <ItemTemplate>
                            <asp:CheckBox ID="DeleteCheckBox" runat="server" />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:CommandField ShowSelectButton="True" />
                    <asp:BoundField DataField="PAYMENTID" HeaderText="PAYMENTID" ReadOnly="True" SortExpression="PAYMENTID" />
                    <asp:BoundField DataField="PAYMENTMETHOD" HeaderText="PAYMENTMETHOD" SortExpression="PAYMENTMETHOD" />
                    <asp:BoundField DataField="AMOUNTPAID" HeaderText="AMOUNTPAID" SortExpression="AMOUNTPAID" />
                    <asp:BoundField DataField="PAYMENTDATE" HeaderText="PAYMENTDATE" SortExpression="PAYMENTDATE" />
                    <asp:BoundField DataField="BOOKINGID" HeaderText="BOOKINGID" SortExpression="BOOKINGID" />
                </Columns>
            </asp:GridView>
            <asp:Button ID="DeleteSelectedButton" runat="server" Text="Delete Checked" CausesValidation="False" OnClick="DeleteSelectedButton_Click" />
            <asp:Label ID="DeleteStatusLabel" runat="server" />
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString5 %>" ProviderName="<%$ ConnectionStrings:ConnectionString5.ProviderName %>" SelectCommand="SELECT * FROM &quot;PAYMENT&quot;"
                InsertCommand="INSERT INTO &quot;PAYMENT&quot; (&quot;PAYMENTID&quot;, &quot;PAYMENTMETHOD&quot;, &quot;AMOUNTPAID&quot;, &quot;PAYMENTDATE&quot;, &quot;BOOKINGID&quot;) VALUES ((SELECT NVL(MAX(&quot;PAYMENTID&quot;),0)+1 FROM &quot;PAYMENT&quot;), :PAYMENTMETHOD, :AMOUNTPAID, :PAYMENTDATE, :BOOKINGID)"
                UpdateCommand="UPDATE &quot;PAYMENT&quot; SET &quot;PAYMENTMETHOD&quot;=:PAYMENTMETHOD, &quot;AMOUNTPAID&quot;=:AMOUNTPAID, &quot;PAYMENTDATE&quot;=:PAYMENTDATE, &quot;BOOKINGID&quot;=:BOOKINGID WHERE &quot;PAYMENTID&quot;=:PAYMENTID"
                DeleteCommand="DELETE FROM &quot;PAYMENT&quot; WHERE &quot;PAYMENTID&quot;=:PAYMENTID">
                <InsertParameters>
                    <asp:Parameter Name="PAYMENTMETHOD" Type="String" />
                    <asp:Parameter Name="AMOUNTPAID" Type="Decimal" />
                    <asp:Parameter Name="PAYMENTDATE" Type="DateTime" />
                    <asp:Parameter Name="BOOKINGID" Type="Int32" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="PAYMENTMETHOD" Type="String" />
                    <asp:Parameter Name="AMOUNTPAID" Type="Decimal" />
                    <asp:Parameter Name="PAYMENTDATE" Type="DateTime" />
                    <asp:Parameter Name="BOOKINGID" Type="Int32" />
                    <asp:Parameter Name="PAYMENTID" Type="Int32" />
                </UpdateParameters>
                <DeleteParameters>
                    <asp:Parameter Name="PAYMENTID" Type="Int32" />
                </DeleteParameters>
            </asp:SqlDataSource>
    </div>
</asp:Content>
