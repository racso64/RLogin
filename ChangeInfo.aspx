<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ChangeInfo.aspx.cs" Inherits="ChangeInfo" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Change User Info</title>
    <link href="StyleChangeInfo.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
    <div id="Page">
    <div id="Containt">
    <asp:LinkButton ID="LinkButton3" runat="server" ForeColor="#006699" causesValidation="false" onclick="LinkButton3_Click" 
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
                
            
            
        </table>
        <br />
        <asp:FileUpload ID="FileUpload1" runat="server" />
        <br />
        <br />
            <asp:Button ID="Button3" runat="server" Text="Update" 
            onclick="Button3_Click" />
        </div>
    </div>
    <div id="Summary">
        <asp:ValidationSummary ID="ValidationSummary1" runat="server" 
            ForeColor="#990000" />
        <br />
        <asp:Label ID="LblMsg" runat="server" Visible="False"></asp:Label>
    </div>
    </form>
</body>
</html>
