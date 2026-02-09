using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Online_Job_Portal.Admin
{
    public partial class ApproveJob : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!Page.IsPostBack)
            {
                var postajob = Master.FindControl("postajob") as System.Web.UI.HtmlControls.HtmlAnchor;
                postajob.InnerHtml = "Approve job";

                //postajob.HRef = "../User/Login.aspx";
                Bindgrid();
            }
        }

        protected void Bindgrid()
        {
            using (DataClasses1DataContext dc = new DataClasses1DataContext())
            {

                var getdata = (from s in dc.emp_createjobs where s.IsApprove != true select new
                {
                   CompanyLogo ="~/logoimage/" + s.CompanyLogo,
                    s.comp_Address,
                    s.CompanyName,
                   
                    s.currency,
                    s.Email,
                    s.Responsibility,
                    s.Qualification,
                    s.Lastdate,
                    s.CompanyDetails,
                    s.JobDescription,
                    s.jobid,
                    s.JobLocation,
                    s.JobTitle,
                    s.JobType,
                    s.Requirement,
                    s.Country,
                    s.Todaydate,
                    s.Vacancy,
                    s.salary,
                    s.CompanyWebsite,
                    s.Jobcategory,
                    s.ExperienceLevel
                }).ToList();
                
                gvapprovejob.DataSource = getdata;
                gvapprovejob.DataBind();
            }
        }
        protected void btnApprove_Click(object sender, EventArgs e)
        {
            using(DataClasses1DataContext dc = new DataClasses1DataContext())
            { string a = (sender as Button).CommandArgument;
                var getdata = (from s in dc.emp_createjobs where s.jobid == int.Parse(a) select s).FirstOrDefault();
                getdata.IsApprove = true;
                dc.SubmitChanges();
                ScriptManager.RegisterStartupScript(Page, Page.GetType(), "str", "alert('Job Is Approved Successfully..');", true);
                Bindgrid();
               //Response.Redirect("../User/Joblisting.aspx");
            }
        }
    }
}