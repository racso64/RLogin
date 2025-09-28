<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Registration.aspx.cs" Inherits="Registration" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User Registration</title>
    <link href="StyleRegistration.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        .style1
        {
            width: 305px;
        }
        .style2
        {
            width: 100px;
        }
        .style3
        {
            width: 175px;
        }
        .style4
        {
            width: 100px;
            height: 42px;
        }
        .style5
        {
            width: 175px;
            height: 42px;
        }
        .style6
        {
            height: 42px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div id="Page">
    <div id="Photo">
        <br />
        <br />
        </div>
    <div id="Containt">
    <asp:LinkButton ID="LinkButton3" runat="server" ForeColor="#006699" CausesValidation="false" onclick="LinkButton3_Click" 
            ><---Back to Home</asp:LinkButton>
        <table class="style1">
            <tr>
                <td class="style2">
                    Your Name:</td>
                <td class="style3">
                    <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                        ControlToValidate="txtName" ErrorMessage="Your Name is Required" 
                        ForeColor="#990000" ToolTip="Your Name is Required">*</asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="style2">
                    Date of Birth:</td>
                <td class="style3">
                    <asp:TextBox ID="txtDateofBirth" runat="server"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                        ControlToValidate="txtDateofBirth" ErrorMessage="Date of Birth is Required" 
                        ForeColor="#990000" ToolTip="Date of Birth is Required">*</asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="style2">
                    Place of Birth:</td>
                <td class="style3">
                    <asp:TextBox ID="txtPlaceOfBirth" runat="server"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                        ControlToValidate="txtPlaceOfBirth" ErrorMessage="Place of Birth is Required" 
                        ForeColor="#990000" ToolTip="Place of Birth is Required">*</asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="style2">
                    Email ID:</td>
                <td class="style3">
                    <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                        ControlToValidate="txtEmail" ErrorMessage="Email-ID is Required" 
                        ForeColor="#990000" ToolTip="Email-ID is Required">*</asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" 
                        ControlToValidate="txtEmail" ErrorMessage="Invalid Email-ID" 
                        ForeColor="#990000" ToolTip="Invalid Email-ID" 
                        ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*">*</asp:RegularExpressionValidator>
                </td>
            </tr>
            <tr>
                <td class="style2">
                    User ID:</td>
                <td class="style3">
                    <asp:TextBox ID="txtUserID" runat="server"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" 
                        ControlToValidate="txtUserID" ErrorMessage="User ID is Required" 
                        ForeColor="#990000" ToolTip="User ID is Required">*</asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="style2">
                    Password:</td>
                <td class="style3">
                    <asp:TextBox ID="txtPassword" TextMode="Password" runat="server"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" 
                        ControlToValidate="txtPassword" ErrorMessage="Password is Required" 
                        ForeColor="#990000" ToolTip="Password is Required">*</asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="style4">
                    Confirm Password:</td>
                <td class="style5">
                    <asp:TextBox ID="txtConfirmPass" runat="server" TextMode="Password"></asp:TextBox>
                </td>
                <td class="style6">
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" 
                        ControlToValidate="txtConfirmPass" ErrorMessage="Confirm Password is Required" 
                        ForeColor="#990000" ToolTip="Confirm Password is Required">*</asp:RequiredFieldValidator>
                    <asp:CompareValidator ID="CompareValidator1" runat="server" 
                        ControlToCompare="txtPassword" ControlToValidate="txtConfirmPass" 
                        ErrorMessage="Password and Confirm Password did not match" ForeColor="#990000" 
                        ToolTip="Password and Confirm Password did not match">*</asp:CompareValidator>
                </td>
            </tr>
        </table>
        <br />
        <asp:FileUpload ID="FileUpload1" runat="server"  />
        <br />
        <br />
            <asp:Button ID="Button3" runat="server" Text="Create" 
            onclick="Button3_Click" />
            <br />
        </div>
        <br />
        <asp:Label ID="LblMsg" runat="server" Visible="False"></asp:Label>
        <br />
    </div>
    <div id="Summary">
        <asp:ValidationSummary ID="ValidationSummary1" runat="server" 
            ForeColor="#990000" />
    </div>
    </form>
</body>
</html>
