<%@ Page Language="C#" AutoEventWireup="true" CodeFile="UserInfo.aspx.cs" Inherits="UserInfo" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="StyleChangeInfo.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
    <div id="Page">
    <div id="Photo">
        <asp:Image ID="Image1" runat="server" Height="200px" 
            ImageUrl="~/Images/1362053889_man.png" Width="188px" />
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
                    <asp:Label ID="lblName" runat="server"></asp:Label>
                </td>
                <td>
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="style2">
                    Date of Birth:</td>
                <td class="style3">
                    <asp:Label ID="lblDateOfBirth" runat="server"></asp:Label>
                </td>
                <td>
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="style2">
                    Place of Birth:</td>
                <td class="style3">
                    <asp:Label ID="lblPlaceOfBirth" runat="server"></asp:Label>
                </td>
                <td>
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="style2">
                    Email ID:</td>
                <td class="style3">
                    <asp:Label ID="lblEmail" runat="server"></asp:Label>
                </td>
                <td>
                    &nbsp;</td>
            </tr>
                
            
            
        </table>
        <br />
        <asp:LinkButton ID="LinkButton1" runat="server" ForeColor="#006699" 
            onclick="LinkButton1_Click">Change Info</asp:LinkButton>
        <br />
        <asp:LinkButton ID="LinkButton2" runat="server" ForeColor="#006699" onclick="LinkButton2_Click" 
            >Change Password</asp:LinkButton>
        <br />
        </div>
    </div>
    <asp:Label ID="LblMsg" runat="server"></asp:Label>
    </form>
</body>
</html>
