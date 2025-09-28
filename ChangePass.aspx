<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ChangePass.aspx.cs" Inherits="ChangePass" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="StyleChangePass.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        .style1
        {            width: 326px;
        }
        .style2
        {
            width: 169px;
        }
        .style3
        {
            width: 19px;
        }
        .style4
        {
            width: 140px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div id="Page">
    <div id="Containt">
    <asp:LinkButton ID="LinkButton3" runat="server" ForeColor="#006699" CausesValidation="false" onclick="LinkButton3_Click" 
            ><---Back to Home</asp:LinkButton>
        <table class="style1">
            <tr>
                <td class="style4">
                    Old Password</td>
                <td class="style2">
                    <asp:TextBox ID="txtOldPass" runat="server"></asp:TextBox>
                </td>
                <td class="style3">
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                        ErrorMessage="Old Password Required" ForeColor="#990000" 
                        ControlToValidate="txtOldPass" ToolTip="Old Password Required">*</asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="style4">
                    New Password</td>
                <td class="style2">
                    <asp:TextBox ID="txtNewPass" runat="server"></asp:TextBox>
                </td>
                <td class="style3">
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                        ErrorMessage="New Password Required" ForeColor="#990000" 
                        ControlToValidate="txtNewPass" ToolTip="New Password Required">*</asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="style4">
                    Confirm Password</td>
                <td class="style2">
                    <asp:TextBox ID="txtConfirmPass" runat="server"></asp:TextBox>
                </td>
                <td class="style3">
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                        ErrorMessage="Confirm Password Required" ForeColor="#990000" 
                        ControlToValidate="txtConfirmPass" ToolTip="Confirm Password Required">*</asp:RequiredFieldValidator>
                    <asp:CompareValidator ID="CompareValidator1" runat="server" 
                        ControlToCompare="txtConfirmPass" ControlToValidate="txtNewPass" 
                        ErrorMessage="New Password and Confirm Password must be same" 
                        ForeColor="#990000">*</asp:CompareValidator>
                </td>
            </tr>
            
        </table>
        </div>
    <div id="Option">
        <asp:Button ID="btnUpdate" runat="server" Text="Update" Width="87px" 
            onclick="btnUpdate_Click" />
        </div>
        <div id="Option2">
        
            <asp:ValidationSummary ID="ValidationSummary1" runat="server" 
                ForeColor="#990000" />
        
            <br />
        <asp:Label ID="LblMsg" runat="server" Visible="False"></asp:Label>
        
        </div>
    </div>
    </form>
</body>
</html>
