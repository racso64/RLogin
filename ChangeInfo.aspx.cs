using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.IO;

public partial class ChangeInfo : System.Web.UI.Page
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

            string sSQL = "Update UserInfo set UserName=@d3,DateOfBirth=@d4,PlaceOfBirth=@d5,EmailID=@d6,UserPic=@d7 Where UserId=@d1";
            SqlCommand cmd = new SqlCommand(sSQL, cn);


            // UserID
            SqlParameter UserID = new SqlParameter("@d1", SqlDbType.VarChar, 8);
            UserID.Value = Session["user_name"].ToString();
            cmd.Parameters.Add(UserID);

            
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

            FileUpload img = (FileUpload)FileUpload1;
            Byte[] imgByte = null;
            if (img.HasFile && img.PostedFile != null)
            {
                HttpPostedFile File = FileUpload1.PostedFile;
                imgByte = new Byte[File.ContentLength];
                File.InputStream.Read(imgByte, 0, File.ContentLength);
            }
            else
            {
                LblMsg.Visible = true;
                LblMsg.Text = "Please Select Image File";    //checking if file uploader has no file selected
            }

            // image content
            SqlParameter photo = new SqlParameter("@d7", SqlDbType.VarBinary);
            photo.Value = imgByte;
            cmd.Parameters.Add(photo);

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