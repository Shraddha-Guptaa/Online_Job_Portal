using System;
using System.Collections.Generic;
using System.Linq;
using System.Configuration;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Online_Job_Portal.User
{
    public partial class Register : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;
        string str = ConfigurationManager.ConnectionStrings["cs"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
           
        }
//        userid username    email password    name mobile  tenthgrd twelgrd graduationgrd postgradgrd experience Resume  address country state project Summary
//1	shradhhda sdfadf@dhfj	12	shrddha gupta	1234567890	NULL NULL    NULL NULL    NULL NULL    fdf	14	SDFAF NULL    NULL

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            try
            {
                con = new SqlConnection(str);

                String selectText = "SELECT COUNT(*) FROM Userdetail";
                // Create the command to count the records.
                SqlCommand cmd = new SqlCommand(selectText, con);
                // Execute the command, storing the results.
                con.Open();
                int recordCount = (int)cmd.ExecuteScalar();
                con.Close();


                string query = @"insert into Userdetail (username,email,password,name,mobile,country,state,address, tenthgrd, twelgrd, graduationgrd, postgradgrd, experience ,Resume ,  project, Summary)
                                                    values(@username,@email,@password,@name,@mobile,@country,@state,@address, @tenthgrd, @twelgrd, @graduationgrd, @postgradgrd, @experience ,@Resume ,  @project, @Summary)";
                cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@username", txtUsername.Text.Trim());
                cmd.Parameters.AddWithValue("@email", txtEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@password", txtConfirmPassword.Text.Trim());
                cmd.Parameters.AddWithValue("@name", txtName.Text.Trim());
                cmd.Parameters.AddWithValue("@mobile", txtMobile.Text.Trim());
                cmd.Parameters.AddWithValue("@country", ddlcountry.SelectedItem.Text.Trim());
                cmd.Parameters.AddWithValue("@state", txtstate.Text.Trim());
                cmd.Parameters.AddWithValue("@address", txtAddress.Text.Trim());
                cmd.Parameters.AddWithValue("@twelgrd", txttwelth.Text.Trim());
                cmd.Parameters.AddWithValue("@graduationgrd", txtug.Text.Trim());
                cmd.Parameters.AddWithValue("@postgradgrd", txtpg.Text.Trim());
                cmd.Parameters.AddWithValue("@experience", txtExperience.Text.Trim());
                cmd.Parameters.AddWithValue("@project", txtProject.Text.Trim());
                cmd.Parameters.AddWithValue("@Summary", txtwhy.Text.Trim());
                cmd.Parameters.AddWithValue("@tenthgrd", txttenth.Text.Trim());
                string path = Server.MapPath("~/Resume/") + ((recordCount + 1) + fileres.FileName);//storing resume in project folder 
                fileres.PostedFile.SaveAs(path);
                cmd.Parameters.AddWithValue("@Resume",  fileres.FileName);//storing resume in database
                con.Open();
                int r = cmd.ExecuteNonQuery();
                if (r > 0)
                {
                    lblMsg.Visible = true;
                    lblMsg.Text = "Registered Successfully!";
                    lblMsg.CssClass = " alert alert-success";
                    clear();
                }
                else
                {
                    lblMsg.Visible = true;
                    lblMsg.Text = "cannot save record now, Please Try after sometime...";
                    lblMsg.CssClass = "alert alert-danger";
                    clear();

                }
            }
            catch (SqlException ex)
            {
                if (ex.Message.Contains("Violation of UNIQUE KEY constraint"))
                {
                    lblMsg.Visible = true;
                    lblMsg.Text = "<b>" + txtUsername.Text.Trim() +" "+ "</b>username already exist.."; 
                    lblMsg.CssClass = "alert alert-danger";
                    clear();
                }
                else
                {
                    Response.Write("<script>alert('" + ex.Message + "');</script>");
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('" + ex.Message + "');</script>");
            }
            finally {
                con.Close();
            }



        }
        private void clear()
        {
            txtAddress.Text = string.Empty;
            txtConfirmPassword.Text = string.Empty;
            txtEmail.Text = string.Empty;
            txtMobile.Text = string.Empty;
            txtName.Text = string.Empty;
            txtstate.Text = string.Empty;
            txtPassword.Text = string.Empty;
            txtUsername.Text = string.Empty;
            ddlcountry.ClearSelection();

        }
}   }