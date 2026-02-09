using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;

namespace Online_Job_Portal.User
{
    public partial class usermaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            if (Session["user"] != null || Session["employ"] != null)
            {
                Btnregister.Text = "Log Out";
                BtnLogin.Visible = false;
                profilelogo.Visible = true;

                if (Session["employ"] != null)
                {
                 
                    postajob.InnerHtml = "Create Job Post";
                    postajob.HRef = "../Employer/jobpost.aspx";
                    profilelogo.HRef = "../Employer/employProfile.aspx";
                    if(profilelogo.HRef== "../Employer/employProfile.aspx")
                    {
                        profilelogo.Visible = true;
                        Btnregister.Text = "Log Out";
                        BtnLogin.Visible = false;
                    }
                   
                }
            }
            else
            {
                Btnregister.Text = "Register";


            }
        }

        protected void Btnregister_Click(object sender, EventArgs e)
        {
            if (Btnregister.Text == "Log Out")
            {
                if (hiddenLogout.Value == "true")
                {
                    if (Session["user"] != null)
                    {
                        // Perform logout actions
                        Session["user"] = null;
                        Session["userid"] = null;
                        Session.Clear();
                        Session.Abandon();
                        Response.Redirect("default.aspx");
                    }
                    else if (Session["employ"] != null)
                    {
                        Session["employ"] = null;
                        Session["employerid"] = null;
                        Session.Clear();
                        Session.Abandon();
                        Response.Redirect("../User/default.aspx");
                    }


                }
            }

            else if (Btnregister.Text == "Register")
            {
                Response.Redirect("Register.aspx");
            }

        }

        protected void BtnLogin_Click(object sender, EventArgs e)
        {
            Response.Redirect("login.aspx");
        }





    }
}



