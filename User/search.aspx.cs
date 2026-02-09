using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Online_Job_Portal.User
{
    public partial class search : System.Web.UI.Page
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


        protected void ddllocation_SelectedIndexChanged(object sender, EventArgs e)
        {
            using (DataClasses1DataContext dc = new DataClasses1DataContext())
            {

                var getdata = (from s in dc.emp_createjobs where s.IsApprove == true && s.JobLocation == ddllocation.SelectedItem.Text select s).ToList();
            }
        }


        protected void Btn_apply_Click(object sender, EventArgs e)
        {
            if (Session["user"] != null)
            {


                Button btnapply = (Button)sender;
                string jobID =btnapply.CommandArgument;

                Response.Redirect("Jobdetail.aspx?id=" + jobID);
                //Response.Redirect("Jobdetail.aspx");
            }
            else
            {
                ScriptManager.RegisterStartupScript(Page, Page.GetType(), "str", ("alert('Login To Apply..');"), true);
            }
        }

       
        protected void clear()
        {
            ddlcate.SelectedValue = ddllocation.SelectedValue = ddlexperience.SelectedValue = "0";
        }

        protected void Datagrid()
        {
            using (DataClasses1DataContext dc = new DataClasses1DataContext())
            {
                if (ddlcate.SelectedValue != null || ddllocation.SelectedValue != null || ddlexperience.SelectedValue != null)
                {

                    var getdata = (from s in dc.emp_createjobs
                                   where s.IsApprove == true &&( s.JobLocation == ddllocation.SelectedItem.Text ||
                             s.Jobcategory == ddlcate.SelectedItem.Text || s.ExperienceLevel == ddlexperience.SelectedItem.Text)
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

        protected void ddlcate_SelectedIndexChanged(object sender, EventArgs e)
        {
            using (DataClasses1DataContext dc = new DataClasses1DataContext())
            {
                var getdata = (from s in dc.emp_createjobs where s.IsApprove == true && s.Jobcategory==ddlcate.SelectedItem.Text select s).ToList();
            }
        }

        protected void Btnsearch_Click(object sender, EventArgs e)
        {
            
                if (ddlcate.SelectedValue != null || ddllocation.SelectedValue != null || ddlexperience.SelectedValue != null)
                {
                    ddlexperience_SelectedIndexChanged(sender, e);
                    ddlcate_SelectedIndexChanged(sender, e);
                    ddllocation_SelectedIndexChanged(sender, e);
                    Datagrid();

                }
                else
                {

                }
            
        }
    }
    
}