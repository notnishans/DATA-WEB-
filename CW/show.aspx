<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="show.aspx.cs" Inherits="CW.show" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:FormView ID="FormView1" runat="server" AllowPaging="True" DataKeyNames="SHOWID" DataSourceID="SqlDataSource1" DefaultMode="ReadOnly">
                <EditItemTemplate>
                    SHOWID:
                    <asp:Label ID="SHOWIDLabel1" runat="server" Text='<%# Eval("SHOWID") %>' />
                    <br />
                    SHOWDATE:
                    <asp:TextBox ID="SHOWDATETextBox" runat="server" Text='<%# Bind("SHOWDATE") %>' />
                    <asp:RequiredFieldValidator ID="SHOWDATERequiredEdit" runat="server" ControlToValidate="SHOWDATETextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="SHOWDATETypeEdit" runat="server" ControlToValidate="SHOWDATETextBox" Operator="DataTypeCheck" Type="Date" ErrorMessage="(date)" Display="Dynamic" />
                    <br />
                    SHOWTIME:
                    <asp:TextBox ID="SHOWTIMETextBox" runat="server" Text='<%# Bind("SHOWTIME") %>' />
                    <asp:RequiredFieldValidator ID="SHOWTIMERequiredEdit" runat="server" ControlToValidate="SHOWTIMETextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="SHOWTIMETypeEdit" runat="server" ControlToValidate="SHOWTIMETextBox" Operator="DataTypeCheck" Type="Date" ErrorMessage="(date/time)" Display="Dynamic" />
                    <br />
                    ISPUBLICHOLIDAY:
                    <asp:CheckBox ID="ISPUBLICHOLIDAYCheckBox" runat="server" Checked='<%# Bind("ISPUBLICHOLIDAY") %>' />
                    <br />
                    ISNEWRELEASEWEEK:
                    <asp:CheckBox ID="ISNEWRELEASEWEEKCheckBox" runat="server" Checked='<%# Bind("ISNEWRELEASEWEEK") %>' />
                    <br />
                    RESERVATIONEXPIRYTIME:
                    <asp:TextBox ID="RESERVATIONEXPIRYTIMETextBox" runat="server" Text='<%# Bind("RESERVATIONEXPIRYTIME") %>' />
                    <asp:RequiredFieldValidator ID="RESERVATIONEXPIRYTIMERequiredEdit" runat="server" ControlToValidate="RESERVATIONEXPIRYTIMETextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="RESERVATIONEXPIRYTIMETypeEdit" runat="server" ControlToValidate="RESERVATIONEXPIRYTIMETextBox" Operator="DataTypeCheck" Type="Date" ErrorMessage="(date/time)" Display="Dynamic" />
                    <br />
                    MOVIEID:
                    <asp:TextBox ID="MOVIEIDTextBox" runat="server" Text='<%# Bind("MOVIEID") %>' />
                    <asp:RequiredFieldValidator ID="MOVIEIDRequiredEdit" runat="server" ControlToValidate="MOVIEIDTextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="MOVIEIDTypeEdit" runat="server" ControlToValidate="MOVIEIDTextBox" Operator="DataTypeCheck" Type="Integer" ErrorMessage="(number)" Display="Dynamic" />
                    <br />
                    HALLID:
                    <asp:TextBox ID="HALLIDTextBox" runat="server" Text='<%# Bind("HALLID") %>' />
                    <asp:RequiredFieldValidator ID="HALLIDRequiredEdit" runat="server" ControlToValidate="HALLIDTextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="HALLIDTypeEdit" runat="server" ControlToValidate="HALLIDTextBox" Operator="DataTypeCheck" Type="Integer" ErrorMessage="(number)" Display="Dynamic" />
                    <br />
                    <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="Update" />
                    &nbsp;<asp:LinkButton ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" />
                </EditItemTemplate>
                <InsertItemTemplate>
                    SHOWID:
                    <asp:Label ID="SHOWIDAutoLabel" runat="server" Text="(Auto-generated)" />
                    <br />
                    SHOWDATE:
                    <asp:TextBox ID="SHOWDATETextBox" runat="server" Text='<%# Bind("SHOWDATE") %>' />
                    <asp:RequiredFieldValidator ID="SHOWDATERequiredInsert" runat="server" ControlToValidate="SHOWDATETextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="SHOWDATETypeInsert" runat="server" ControlToValidate="SHOWDATETextBox" Operator="DataTypeCheck" Type="Date" ErrorMessage="(date)" Display="Dynamic" />
                    <br />
                    SHOWTIME:
                    <asp:TextBox ID="SHOWTIMETextBox" runat="server" Text='<%# Bind("SHOWTIME") %>' />
                    <asp:RequiredFieldValidator ID="SHOWTIMERequiredInsert" runat="server" ControlToValidate="SHOWTIMETextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="SHOWTIMETypeInsert" runat="server" ControlToValidate="SHOWTIMETextBox" Operator="DataTypeCheck" Type="Date" ErrorMessage="(date/time)" Display="Dynamic" />
                    <br />
                    ISPUBLICHOLIDAY:
                    <asp:CheckBox ID="ISPUBLICHOLIDAYCheckBox" runat="server" Checked='<%# Bind("ISPUBLICHOLIDAY") %>' />
                    <br />
                    ISNEWRELEASEWEEK:
                    <asp:CheckBox ID="ISNEWRELEASEWEEKCheckBox" runat="server" Checked='<%# Bind("ISNEWRELEASEWEEK") %>' />
                    <br />
                    RESERVATIONEXPIRYTIME:
                    <asp:TextBox ID="RESERVATIONEXPIRYTIMETextBox" runat="server" Text='<%# Bind("RESERVATIONEXPIRYTIME") %>' />
                    <asp:RequiredFieldValidator ID="RESERVATIONEXPIRYTIMERequiredInsert" runat="server" ControlToValidate="RESERVATIONEXPIRYTIMETextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="RESERVATIONEXPIRYTIMETypeInsert" runat="server" ControlToValidate="RESERVATIONEXPIRYTIMETextBox" Operator="DataTypeCheck" Type="Date" ErrorMessage="(date/time)" Display="Dynamic" />
                    <br />
                    MOVIEID:
                    <asp:TextBox ID="MOVIEIDTextBox" runat="server" Text='<%# Bind("MOVIEID") %>' />
                    <asp:RequiredFieldValidator ID="MOVIEIDRequiredInsert" runat="server" ControlToValidate="MOVIEIDTextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="MOVIEIDTypeInsert" runat="server" ControlToValidate="MOVIEIDTextBox" Operator="DataTypeCheck" Type="Integer" ErrorMessage="(number)" Display="Dynamic" />
                    <br />
                    HALLID:
                    <asp:TextBox ID="HALLIDTextBox" runat="server" Text='<%# Bind("HALLID") %>' />
                    <asp:RequiredFieldValidator ID="HALLIDRequiredInsert" runat="server" ControlToValidate="HALLIDTextBox" ErrorMessage="*" Display="Dynamic" />
                    <asp:CompareValidator ID="HALLIDTypeInsert" runat="server" ControlToValidate="HALLIDTextBox" Operator="DataTypeCheck" Type="Integer" ErrorMessage="(number)" Display="Dynamic" />
                    <br />
                    <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Insert" />
                    &nbsp;<asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" />
                </InsertItemTemplate>
                <ItemTemplate>
                    SHOWID:
                    <asp:Label ID="SHOWIDLabel" runat="server" Text='<%# Eval("SHOWID") %>' />
                    <br />
                    SHOWDATE:
                    <asp:Label ID="SHOWDATELabel" runat="server" Text='<%# Bind("SHOWDATE") %>' />
                    <br />
                    SHOWTIME:
                    <asp:Label ID="SHOWTIMELabel" runat="server" Text='<%# Bind("SHOWTIME") %>' />
                    <br />
                    ISPUBLICHOLIDAY:
                    <asp:Label ID="ISPUBLICHOLIDAYLabel" runat="server" Text='<%# Bind("ISPUBLICHOLIDAY") %>' />
                    <br />
                    ISNEWRELEASEWEEK:
                    <asp:Label ID="ISNEWRELEASEWEEKLabel" runat="server" Text='<%# Bind("ISNEWRELEASEWEEK") %>' />
                    <br />
                    RESERVATIONEXPIRYTIME:
                    <asp:Label ID="RESERVATIONEXPIRYTIMELabel" runat="server" Text='<%# Bind("RESERVATIONEXPIRYTIME") %>' />
                    <br />
                    MOVIEID:
                    <asp:Label ID="MOVIEIDLabel" runat="server" Text='<%# Bind("MOVIEID") %>' />
                    <br />
                    HALLID:
                    <asp:Label ID="HALLIDLabel" runat="server" Text='<%# Bind("HALLID") %>' />
                    <br />
                    <asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="New" />
                    &nbsp;<asp:LinkButton ID="EditButton" runat="server" CausesValidation="False" CommandName="Edit" Text="Edit" />
                    &nbsp;<asp:LinkButton ID="DeleteButton" runat="server" CausesValidation="False" OnClientClick="return confirm('Delete checked rows?');" OnClick="DeleteSelectedButton_Click" Text="Delete" />

                </ItemTemplate>
            </asp:FormView>
            <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="SHOWID" DataSourceID="SqlDataSource1">
                <Columns>
                    <asp:TemplateField HeaderText="Delete">
                        <ItemTemplate>
                            <asp:CheckBox ID="DeleteCheckBox" runat="server" />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:CommandField ShowSelectButton="True" />
                    <asp:BoundField DataField="SHOWID" HeaderText="SHOWID" ReadOnly="True" SortExpression="SHOWID" />
                    <asp:BoundField DataField="SHOWDATE" HeaderText="SHOWDATE" SortExpression="SHOWDATE" />
                    <asp:BoundField DataField="SHOWTIME" HeaderText="SHOWTIME" SortExpression="SHOWTIME" />
                    <asp:BoundField DataField="ISPUBLICHOLIDAY" HeaderText="ISPUBLICHOLIDAY" SortExpression="ISPUBLICHOLIDAY" />
                    <asp:BoundField DataField="ISNEWRELEASEWEEK" HeaderText="ISNEWRELEASEWEEK" SortExpression="ISNEWRELEASEWEEK" />
                    <asp:BoundField DataField="RESERVATIONEXPIRYTIME" HeaderText="RESERVATIONEXPIRYTIME" SortExpression="RESERVATIONEXPIRYTIME" />
                    <asp:BoundField DataField="MOVIEID" HeaderText="MOVIEID" SortExpression="MOVIEID" />
                    <asp:BoundField DataField="HALLID" HeaderText="HALLID" SortExpression="HALLID" />
                </Columns>
            </asp:GridView>
            <asp:Button ID="DeleteSelectedButton" runat="server" Text="Delete Checked" CausesValidation="False" OnClick="DeleteSelectedButton_Click" />
            <asp:Label ID="DeleteStatusLabel" runat="server" />
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString4 %>" ProviderName="<%$ ConnectionStrings:ConnectionString4.ProviderName %>" SelectCommand="SELECT * FROM &quot;SHOW&quot;"
                InsertCommand="INSERT INTO &quot;SHOW&quot; (&quot;SHOWID&quot;, &quot;SHOWDATE&quot;, &quot;SHOWTIME&quot;, &quot;ISPUBLICHOLIDAY&quot;, &quot;ISNEWRELEASEWEEK&quot;, &quot;RESERVATIONEXPIRYTIME&quot;, &quot;MOVIEID&quot;, &quot;HALLID&quot;) VALUES ((SELECT NVL(MAX(&quot;SHOWID&quot;),0)+1 FROM &quot;SHOW&quot;), :SHOWDATE, :SHOWTIME, :ISPUBLICHOLIDAY, :ISNEWRELEASEWEEK, :RESERVATIONEXPIRYTIME, :MOVIEID, :HALLID)"
                UpdateCommand="UPDATE &quot;SHOW&quot; SET &quot;SHOWDATE&quot;=:SHOWDATE, &quot;SHOWTIME&quot;=:SHOWTIME, &quot;ISPUBLICHOLIDAY&quot;=:ISPUBLICHOLIDAY, &quot;ISNEWRELEASEWEEK&quot;=:ISNEWRELEASEWEEK, &quot;RESERVATIONEXPIRYTIME&quot;=:RESERVATIONEXPIRYTIME, &quot;MOVIEID&quot;=:MOVIEID, &quot;HALLID&quot;=:HALLID WHERE &quot;SHOWID&quot;=:SHOWID"
                DeleteCommand="DELETE FROM &quot;SHOW&quot; WHERE &quot;SHOWID&quot;=:SHOWID">
                <InsertParameters>
                    <asp:Parameter Name="SHOWDATE" Type="DateTime" />
                    <asp:Parameter Name="SHOWTIME" Type="DateTime" />
                    <asp:Parameter Name="ISPUBLICHOLIDAY" Type="Boolean" />
                    <asp:Parameter Name="ISNEWRELEASEWEEK" Type="Boolean" />
                    <asp:Parameter Name="RESERVATIONEXPIRYTIME" Type="DateTime" />
                    <asp:Parameter Name="MOVIEID" Type="Int32" />
                    <asp:Parameter Name="HALLID" Type="Int32" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="SHOWDATE" Type="DateTime" />
                    <asp:Parameter Name="SHOWTIME" Type="DateTime" />
                    <asp:Parameter Name="ISPUBLICHOLIDAY" Type="Boolean" />
                    <asp:Parameter Name="ISNEWRELEASEWEEK" Type="Boolean" />
                    <asp:Parameter Name="RESERVATIONEXPIRYTIME" Type="DateTime" />
                    <asp:Parameter Name="MOVIEID" Type="Int32" />
                    <asp:Parameter Name="HALLID" Type="Int32" />
                    <asp:Parameter Name="SHOWID" Type="Int32" />
                </UpdateParameters>
                <DeleteParameters>
                    <asp:Parameter Name="SHOWID" Type="Int32" />
                </DeleteParameters>
            </asp:SqlDataSource>
        </div>
    </form>
</body>
</html>
