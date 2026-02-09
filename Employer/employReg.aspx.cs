using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Online_Job_Portal.Employer
{
    public partial class employReg : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;
        string str = ConfigurationManager.ConnectionStrings["cs"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            //// Access the master page and find the control
            //var navRegisterButton = Master.FindControl("navRegisterButton") as System.Web.UI.HtmlControls.HtmlAnchor;
            //if (navRegisterButton != null)
            //{
            //    navRegisterButton.InnerText = "Login";
            //    navRegisterButton.HRef = "../Employer/employlogin.aspx";
            //    //navregisterbutton.innerhtml +=" " + "<i class='fa fa-arrow-right'></i>";
            //}


        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            try
            {
                con = new SqlConnection(str);
                string query = @"insert into Employerdetail (companyname,email,password,name,mobile,country,state,address)values(@companyname,@email,@password,@name,@mobile,@country,@state,@address)";
                cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@companyname", txtcompany.Text.Trim());
                cmd.Parameters.AddWithValue("@email", txtEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@password", txtConfirmPassword.Text.Trim());
                cmd.Parameters.AddWithValue("@name", txtName.Text.Trim());
                cmd.Parameters.AddWithValue("@mobile", txtMobile.Text.Trim());
                cmd.Parameters.AddWithValue("@country", ddlcountry.SelectedValue.Trim());
                cmd.Parameters.AddWithValue("@state", txtstate.Text.Trim());
                cmd.Parameters.AddWithValue("@address", txtAddress.Text.Trim());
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
                    lblMsg.Text = "<b>" + txtcompany.Text.Trim() + " " + "</b>username already exist..";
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
            finally
            {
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
            txtcompany.Text = string.Empty;
            ddlcountry.ClearSelection();

        }

    }
}
