<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="one.aspx.cs" Inherits="RangeValidation.one" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
    </style>
</head>
<body style="width: 836px">
    <form id="form1" runat="server">
        <div>

            <table class="auto-style1">
                <tr>
                    <td colspan="3" align="center">Journy planner</td>
                </tr>
                <tr>
                    <td>Enter Name</td>
                    <td>
                        <asp:TextBox ID="txtname" runat="server"></asp:TextBox>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtname" Display="Dynamic" ErrorMessage="Please enter name, name should not be blank" ForeColor="#FF3300" SetFocusOnError="True"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td>Enter age</td>
                    <td>
                        <asp:TextBox ID="txtage" runat="server"></asp:TextBox>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtage" Display="Dynamic" ErrorMessage="age can't  be left" ForeColor="#FF3300" SetFocusOnError="True"></asp:RequiredFieldValidator>
                        <br />
                        <asp:RangeValidator ID="RangeValidator1" runat="server" ControlToValidate="txtage" Display="Dynamic" ErrorMessage="enter age between range 5 to 65" ForeColor="#FF3300" MaximumValue="65" MinimumValue="5" SetFocusOnError="True" Type="Integer"></asp:RangeValidator>
                    </td>
                </tr>
                <tr>
                    <td>Date of Journey</td>
                    <td>
                        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

                        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                            <ContentTemplate>

                                <asp:TextBox ID="txtdate" runat="server"></asp:TextBox>
                                <asp:ImageButton ID="ImageButton1" runat="server" Height="35px" ImageUrl="~/image/ZeeResizer.png" Style="margin-top: 2px" Width="33px" OnClick="ImageButton1_Click" />
                                <br />
                                <asp:Calendar ID="clddate" runat="server" OnSelectionChanged="clddate_SelectionChanged"></asp:Calendar>

                            </ContentTemplate>

                        </asp:UpdatePanel>
                       
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtdate" Display="Dynamic" ErrorMessage="Journy date can't be left emplty" ForeColor="#FF3300" SetFocusOnError="True"></asp:RequiredFieldValidator>
                        <br />
                        <br />
                        <asp:RangeValidator ID="RangeValidator2" runat="server" ControlToValidate="txtdate" Display="Dynamic" ErrorMessage="90 days between current date" ForeColor="#FF3300" SetFocusOnError="True" Type="Date"></asp:RangeValidator>
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>
                        <asp:Button ID="btnconform" runat="server" BackColor="Lime" ForeColor="#333300" Text="Conform booking" />
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td colspan="3">
                        <asp:Label ID="lblmsg" runat="server" Text="Label"></asp:Label>
                    </td>
                </tr>
            </table>

        </div>
    </form>
</body>
</html>
