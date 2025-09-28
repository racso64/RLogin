<%@ Page Language="C#" AutoEventWireup="true" CodeFile="FrmMain.aspx.cs" Inherits="FrmMain" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Advance Login Form</title>
    <link href="StyleFormMain.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
    <div id="Page">
    <div id="Option">
        <asp:ImageButton cssClass="ImageCls" ID="ImageButton1" runat="server" 
            ImageUrl="~/Images/1382887522_12-Desktop.png" ToolTip="Registration" 
            ImageAlign="Middle" onclick="ImageButton1_Click" />
        <br />
        <asp:Label cssClass="lblCls" ID="Label4" runat="server" Text="Registration"></asp:Label>
        <br />
        <br />
        <asp:ImageButton cssClass="ImageCls" ID="ImageButton4" runat="server" 
            ImageUrl="~/Images/wordpress-registration.png" ToolTip="Lagout" 
            ImageAlign="Middle" onclick="ImageButton4_Click" />
        <br />
        <asp:Label cssClass="lblCls2" ID="Label5" runat="server" Text="User Info"></asp:Label>
        <br />
        <br />
        <asp:ImageButton cssClass="ImageCls" ID="ImageButton3" runat="server" 
            ImageUrl="~/Images/1382896195_logout.png" ToolTip="Lagout" 
            ImageAlign="Middle" onclick="ImageButton3_Click" />
        <br />
        <asp:Label cssClass="lblCls3" ID="Label6" runat="server" Text="Logout"></asp:Label>
        </div>
    <div id="Heading">
        <asp:Label ID="Label3" runat="server" Font-Bold="True" Font-Italic="True" 
            Font-Names="Monotype Corsiva" Font-Size="18px" ForeColor="Black" 
            Text="Advance Login Form"></asp:Label>
        </div>
    </div>
    </form>
</body>
</html>
