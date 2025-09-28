<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login</title>
    <link href="StyleSheet.css" rel="stylesheet" type="text/css" />
</head>
<body style="height:375px";>
    <form id="form1" runat="server">
    <div id="Page">
    <div id="Option">
&nbsp;&nbsp; 
        <asp:Label ID="Label3" runat="server" Font-Bold="True" Font-Italic="True" 
            Font-Names="Monotype Corsiva" Font-Size="18px" ForeColor="White" 
            Text="Advance Login Form"></asp:Label>
        </div>   
    <div id="Header">
&nbsp;<div id="Containt">
            <asp:Image ID="Image1" runat="server" Height="135px" 
                ImageUrl="~/Images/1357266673_kdmconfig.png" Width="146px" />
        </div>
        <div id=Containt>
            <asp:Label ID="Label4" runat="server" ForeColor="Black" Text="User Name"></asp:Label>
            <br />
            <asp:TextBox ID="txtUserName" runat="server" Height="26px" Width="175px"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                ControlToValidate="txtUserName" ErrorMessage="UserName is Required" 
                ForeColor="Red">*</asp:RequiredFieldValidator>
            <br />
            <br />
            <asp:Label ID="Label5" runat="server" ForeColor="Black" Text="Password"></asp:Label>
            <br />
            <asp:TextBox ID="txtPassword" runat="server"  TextMode="Password" Height="26px" Width="175px"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                ControlToValidate="txtPassword" ErrorMessage="Password is Required" 
                ForeColor="Red">*</asp:RequiredFieldValidator>
            <br />
            Remember me:
    <asp:CheckBox ID="chkRememberMe" runat="server" /><br />
            <br />
            <asp:Button ID="Button1" runat="server" Text="Login" onclick="Button1_Click" />
        </div>
        
    </div>
    <div id="Footer">
            <asp:HyperLink ID="HyperLink1" runat="server" ForeColor="Blue" Visible="False">Foget Password</asp:HyperLink>
            <br />
            <asp:Label ID="LblMsg" runat="server" ForeColor="Red"></asp:Label>
            </div>
    </div>
    </form>
    <p>
        &nbsp;</p>
    <p>
        &nbsp;</p>
</body>
</html>
