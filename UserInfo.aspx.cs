using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.IO;

public partial class UserInfo : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["user_name"] == null)
            {
                Response.Redirect("~/Default.aspx");
            }
            try
            {
                SqlConnection cn = new SqlConnection("Server=.\\SQLExpress; AttachDbFilename=|DataDirectory|\\Testing.mdf;Integrated Security=True;User Instance=True;");
                if (cn.State == ConnectionState.Open)
                {
                    cn.Close();
                }
                cn.Open();

                SqlDataReader dr1 = null;
                SqlCommand com1 = new SqlCommand();


                com1.CommandText = "select [UserID],[UserName],[DateOfBirth],[PlaceOfBirth],[EmailID],[UserPic] from userinfo where userid = '" + Session["user_name"].ToString() + "'";
                com1.Connection = cn;
                dr1 = com1.ExecuteReader();
                if (dr1.Read())
                {
                    lblName.Text = "'" + dr1[1].ToString() + "'";
                    lblDateOfBirth.Text = "'" + dr1[2].ToString() + "'";
                    lblPlaceOfBirth.Text = "'" + dr1[3].ToString() + "'";
                    lblEmail.Text = "'" + dr1[4].ToString() + "'";

                    byte[] image = (byte[])dr1["UserPic"];
                    string str = Convert.ToBase64String(image);
                    Image1.ImageUrl = "data:Image/png;base64," + str;
                }
                cn.Close();
                dr1.Close();
                return;
            }

            catch (Exception ex)
            {
                LblMsg.Text = "Error: " + ex.Message.ToString();
            }
        }
    }
    protected void LinkButton1_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/ChangeInfo.aspx");
    }
    protected void LinkButton2_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/ChangePass.aspx");
    }
    protected void LinkButton3_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/FrmMain.aspx");
    }
}