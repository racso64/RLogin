using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

public partial class _Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
       
        if (!IsPostBack)
        {
            HyperLink1.Visible = false;
            if (Request.Cookies["UserName"] != null && Request.Cookies["Password"] != null)
            {
                chkRememberMe.Checked = true;
                txtUserName.Text = Request.Cookies["UserName"].Value;
                txtPassword.Attributes["value"] = Request.Cookies["Password"].Value;
            }
        }
    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        if (Page.IsValid)
        {
            try
            {
                SqlConnection cn = new SqlConnection("Server=.\\SQLExpress; AttachDbFilename=|DataDirectory|\\Testing.mdf;Integrated Security=True;User Instance=True;");

                if (cn.State == ConnectionState.Open)
                {
                    cn.Close();
                }
                cn.Open();
               // LblMsg.Text = "Con is open";
                SqlDataReader dr1 = null;
                SqlCommand com = new SqlCommand();
                com.CommandText = "select [UserID],[Pass] from UserInfo where UserID = @UName";

                // UserName
                SqlParameter UName = new SqlParameter("@UName", SqlDbType.VarChar, 20);
                UName.Value = txtUserName.Text.ToString();
                com.Parameters.Add(UName);
                com.Connection = cn;

                dr1 = com.ExecuteReader();
                if (dr1.Read())
                {
                    if (dr1["Pass"].ToString() == txtPassword.Text.ToString())
                    {
                        cn.Close();

                        if (chkRememberMe.Checked)
                        {
                            Response.Cookies["UserName"].Expires = DateTime.Now.AddDays(30);
                            Response.Cookies["Password"].Expires = DateTime.Now.AddDays(30);
                        }
                        else
                        {
                            Response.Cookies["UserName"].Expires = DateTime.Now.AddDays(-1);
                            Response.Cookies["Password"].Expires = DateTime.Now.AddDays(-1);

                        }
                        Response.Cookies["UserName"].Value = txtUserName.Text.Trim();
                        Response.Cookies["Password"].Value = txtPassword.Text.Trim();
                        Session["user_name"] = txtUserName.Text.ToString();
                        Response.Redirect("~/FrmMain.aspx");

                    }
                    else
                    {
                        LblMsg.Text = "Password is wrong";
                        cn.Close();
                        HyperLink1.Visible = true;
                        HyperLink1.Text = "Forget Password";
                        txtPassword.Focus();
                        return;

                    }
                }
                else
                {
                    LblMsg.Text = "UserName is wrong";
                    cn.Close();
                    txtUserName.Focus();
                    return;
                }
            }
            catch (Exception ex)
            {
                LblMsg.Text = "Error: " + ex.ToString();
            }
        }
    }
}