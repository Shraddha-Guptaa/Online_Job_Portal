using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Online_Job_Portal.User
{
    public partial class Joblisting : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!Page.IsPostBack)
            {
                using (DataClasses1DataContext dc = new DataClasses1DataContext())
                {
                    var approvejob = (from s in dc.emp_createjobs
                                      where s.IsApprove == true
                                      select new
                                      {
                                          s.jobid,
                                          s.JobTitle,
                                          s.JobType,
                                          s.JobLocation,
                                          s.currency,
                                          s.salary,
                                          CompanyLogo= "../logoimage/" + s.CompanyLogo,
                                          s.Lastdate
                                      }).ToList();
                    DataList1.DataSource = approvejob;             //It will load all the jobs in list
                    DataList1.DataBind();
                    
                }
            }
        }

        protected void BindDatalist()
        {
            using (DataClasses1DataContext dc = new DataClasses1DataContext())
            {

                var approvejob = (from s in dc.emp_createjobs
                                  where s.IsApprove == true
                                  select new
                                  {
                                      s.jobid,
                                      s.JobTitle,
                                      s.JobType,
                                      s.JobLocation,
                                      s.currency,
                                      s.salary,
                                      CompanyLogo = "../logoimage/" + s.CompanyLogo,
                                  }).FirstOrDefault();
                DataList1.DataSource = approvejob;                                                  // it will add one by one to the list when it will approved by admin
                DataList1.DataBind();
                
            }
        }

        protected void Btn_apply_Click(object sender, EventArgs e)
        {
            if (Session["user"] != null)
            {
                Button btnapply = (Button)sender;
                string jobID = btnapply.CommandArgument;

                Response.Redirect("Jobdetail.aspx?id=" + jobID);
            }
            else
            {
                ScriptManager.RegisterStartupScript(Page, Page.GetType(), "str", ("alert('Please Login To Apply..');"), true);

            }
        }
    }
}