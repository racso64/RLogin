using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.IO;

public partial class Registration : System.Web.UI.Page
{
    
    protected void Button5_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/Default.aspx");
    }
    protected void Button3_Click(object sender, EventArgs e)
    {
        try
        {
            SqlConnection cn = new SqlConnection("Server=.\\SQLExpress; AttachDbFilename=|DataDirectory|\\Testing.mdf;Integrated Security=True;User Instance=True;");

            if (cn.State == ConnectionState.Open)
            {
                cn.Close();
            }
            cn.Open();

            string sSQL = "insert into UserInfo(UserID,Pass,UserName,DateOfBirth,PlaceOfBirth,EmailID,UserPic) values(@d1,@d2,@d3,@d4,@d5,@d6,@d7)";
            SqlCommand cmd = new SqlCommand(sSQL, cn);


            // UserID
            SqlParameter UserID = new SqlParameter("@d1", SqlDbType.VarChar, 8);
            UserID.Value = txtUserID.Text.ToString();
            cmd.Parameters.Add(UserID);

            // Password
            SqlParameter Password = new SqlParameter("@d2", SqlDbType.VarChar, 8);
            Password.Value = txtPassword.Text.ToString();
            cmd.Parameters.Add(Password);

            // UserName
            SqlParameter UserName = new SqlParameter("@d3", SqlDbType.VarChar, 15);
            UserName.Value = txtName.Text.ToString();
            cmd.Parameters.Add(UserName);

            //DateOfBirth
            SqlParameter DOB = new SqlParameter("@d4", SqlDbType.Date, 10);
            DOB.Value = txtDateofBirth.Text.ToString();
            cmd.Parameters.Add(DOB);

            // PlaceOfBirth
            SqlParameter POB = new SqlParameter("@d5", SqlDbType.VarChar, 25);
            POB.Value = txtPlaceOfBirth.Text.ToString();
            cmd.Parameters.Add(POB);


            //EmailID
            SqlParameter EmailID = new SqlParameter("@d6", SqlDbType.VarChar, 25);
            EmailID.Value = txtEmail.Text.ToString();
            cmd.Parameters.Add(EmailID);

             if (!FileUpload1.HasFile)
                {
                    LblMsg.Visible = true;
                    LblMsg.Text = "Please Select Image File";    //checking if file uploader has no file selected
                }
                else
                {
                    int length = FileUpload1.PostedFile.ContentLength;
                    byte[] pic = new byte[length];
                    FileUpload1.PostedFile.InputStream.Read(pic, 0, length);

                // image content
                SqlParameter photo = new SqlParameter("@d7", SqlDbType.VarBinary);
                photo.Value = pic;
                cmd.Parameters.Add(photo);

            }
                  
            int temp = 0;
            temp = cmd.ExecuteNonQuery();

            if (temp > 0)
            {
                cn.Close();
                LblMsg.Text = "New Client registerd successfully... ";
                LblMsg.Visible = true;
                LblMsg.ForeColor = System.Drawing.Color.Green;
            }
            else
            {
                LblMsg.Text = "New Client registerd failed... ";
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
}