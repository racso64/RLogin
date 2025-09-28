using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

public partial class ChangePass : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["user_name"] == null)
            {
                Response.Redirect("~/Default.aspx");
            }
        }
    }
    protected void btnUpdate1_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/FrmMain.aspx");
    }
    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        try
        {
           
            SqlConnection cn = new SqlConnection("Server=.\\SQLExpress; AttachDbFilename=|DataDirectory|\\Testing.mdf;Integrated Security=True;User Instance=True;");

            if (cn.State == ConnectionState.Open)
            {
                cn.Close();
            }
            cn.Open();

            string sSQL = "Update UserInfo set pass=@d3 Where UserId=@d1";
            SqlCommand cmd = new SqlCommand(sSQL, cn);


            // UserID
            SqlParameter UserID = new SqlParameter("@d1", SqlDbType.VarChar, 8);
            UserID.Value = Session["user_name"].ToString();
            cmd.Parameters.Add(UserID);


            // Pass
            SqlParameter Password = new SqlParameter("@d3", SqlDbType.VarChar, 15);
            Password.Value = txtNewPass.Text.ToString();
            cmd.Parameters.Add(Password);

            
            
            int temp = 0;
            temp = cmd.ExecuteNonQuery();

            if (temp > 0)
            {
                cn.Close();
                LblMsg.Text = "Update successfully... ";
                LblMsg.Visible = true;
                LblMsg.ForeColor = System.Drawing.Color.Green;
            }
            else
            {
                LblMsg.Text = "Updation failed... ";
                LblMsg.Visible = true;
                LblMsg.ForeColor = System.Drawing.Color.Green;
            }
        }

        catch (Exception ex)
        {
            LblMsg.Text = ex.Message.ToString();
        }
    }
      protected void LinkButton3_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/FrmMain.aspx");
    }

}