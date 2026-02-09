using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Online_Job_Portal.User
{
    public partial class _default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void ddlexperience_SelectedIndexChanged(object sender, EventArgs e)
        {
            using (DataClasses1DataContext dc = new DataClasses1DataContext())
            {
                var getdata = (from s in dc.emp_createjobs where s.IsApprove == true && s.ExperienceLevel == ddlexperience.SelectedItem.Text select s).ToList();

            }
        }
        protected void Datagrid()
        {
            using (DataClasses1DataContext dc = new DataClasses1DataContext())
            {
                if (ddlcategory.SelectedValue != null || ddllocation.SelectedValue != null || ddlexperience.SelectedValue != null)
                {

                    var getdata = (from s in dc.emp_createjobs
                                   where s.IsApprove == true && (s.JobLocation == ddllocation.SelectedItem.Text ||
                             s.Jobcategory == ddlcategory.SelectedItem.Text || s.ExperienceLevel == ddlexperience.SelectedItem.Text)
                                   select new
                                   {
                                       s.jobid,
                                       s.JobTitle,
                                       s.JobType,
                                       s.JobLocation,
                                       s.currency,
                                       s.salary,
                                       CompanyLogo = "../logoimage/" + s.CompanyLogo,
                                       s.Lastdate
                                   }).ToList();

                    DataList1.DataSource = getdata;
                    DataList1.DataBind();

                    if (getdata.Count == 0)
                    {
                        lblmsg.Visible = true;
                        lblmsg.Text = "No Data Found";
                        clear();
                    }
                }
                
            }

        }
        protected void ddlcategory_SelectedIndexChanged(object sender, EventArgs e)
        {
            using (DataClasses1DataContext dc = new DataClasses1DataContext())
            {
                var getdata = (from s in dc.emp_createjobs where s.IsApprove == true && s.Jobcategory == ddlcategory.SelectedItem.Text select s).ToList();
            }
        }


        protected void Btn_apply_Click(object sender, EventArgs e)
        {
            if (Session["user"] != null)
            {
                Response.Redirect("Jobdetail.aspx");
            }
            else
            {
                ScriptManager.RegisterStartupScript(Page, Page.GetType(), "str", ("alert('Login To Apply..');"), true);
            }
        }

        protected void Btnsearch_Click(object sender, EventArgs e)
        {
            if (ddlcategory.SelectedValue != null || ddllocation.SelectedValue != null || ddlexperience.SelectedValue != null)
            {
                ddlexperience_SelectedIndexChanged(sender, e);
                ddlcategory_SelectedIndexChanged(sender, e);
                ddllocation_SelectedIndexChanged1(sender, e);
                Datagrid();
                
                
            }
            else
            {

            }
        }
        protected void clear()
        {
            ddlcategory.SelectedValue = ddllocation.SelectedValue = ddlexperience.SelectedValue = "0";
        }

        protected void ddllocation_SelectedIndexChanged1(object sender, EventArgs e)
        {
            using (DataClasses1DataContext dc = new DataClasses1DataContext())
            {

                var getdata = (from s in dc.emp_createjobs where s.IsApprove==true && s.JobLocation == ddllocation.SelectedItem.Text select s).ToList();
            }
        }
    }
}