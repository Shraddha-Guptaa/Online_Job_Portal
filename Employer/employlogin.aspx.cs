using System;
using System.Collections.Generic;
using System.Linq;
using System.Configuration;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Online_Job_Portal.Employer
{
    public partial class employlogin : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;
        SqlDataReader sdr;
        string str = ConfigurationManager.ConnectionStrings["cs"].ConnectionString;
        
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }

        protected void btnlogin_Click(object sender, EventArgs e)
        {
            try
            {
                con = new SqlConnection(str);
                string query = @"select * from Employerdetail where email = @email and password = @password";
                cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@email", txtEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@password", txtPassword.Text.Trim());
                con.Open();
                sdr = cmd.ExecuteReader();
                if (sdr.Read())
                {
                    Session["employ"] = sdr["email"].ToString();
                    Session["employerid"] = sdr["employerID"].ToString();
                    Response.Redirect("../User/default.aspx", false);
                }
                
                else
                {
                    lblMsg.Visible = true;
                    lblMsg.Text = "Invalid User Credentials..";
                    lblMsg.CssClass = " alert alert-danger";

                }
            }
            catch (SqlException ex)
            {
                Response.Write("<script>alert('" + ex.Message + "');</script>");
                con.Close();
            }
        }

    }
}
