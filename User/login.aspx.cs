using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Online_Job_Portal.User
{
    public partial class login : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;
        SqlDataReader sdr;
        string str = ConfigurationManager.ConnectionStrings["cs"].ConnectionString;
        string username, password = string.Empty;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnlogin_Click(object sender, EventArgs e)
        {
            try
            { 
                con = new SqlConnection(str);
                string query = @"select * from Userdetail where username = @username and password = @password";
                cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@username", txtUsername.Text.Trim());
                cmd.Parameters.AddWithValue("@password", txtPassword.Text.Trim());
                con.Open();
                sdr = cmd.ExecuteReader();
                if(sdr.Read())
                {
                    Session["user"] = sdr["username"].ToString();
                    Session["userid"] = sdr["userID"].ToString();
                    Response.Redirect("default.aspx",false);
                }
                else if (txtUsername.Text == "Admin")
                {
                    username = ConfigurationManager.AppSettings["username"];
                    password = ConfigurationManager.AppSettings["password"];
                    if (username == txtUsername.Text.Trim() && password == txtPassword.Text.Trim())
                    {
                        Session["Admin"] = username;
                        Response.Redirect("../Admin/dashboard.aspx", false);
                    }
                    else
                    {

                        lblMsg.Visible = true;
                        lblMsg.Text = "Invalid Admin Credentials..";
                        lblMsg.CssClass = " alert alert-danger";
                    }
                }
                else
                {
                    lblMsg.Visible = true;
                    lblMsg.Text = "Invalid User Credentials..";
                    lblMsg.CssClass = " alert alert-danger";
                    
                }
            }
            catch(SqlException ex)
            {
                Response.Write("<script>alert('" + ex.Message + "');</script>");
                con.Close();
            }
        }
      
    }

}