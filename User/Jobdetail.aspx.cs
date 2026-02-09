using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Online_Job_Portal.User
{
    public partial class Jobdetail : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack)
            {

                Binddata();
            }
        }


        protected void Binddata()
        {
            using (DataClasses1DataContext dc = new DataClasses1DataContext())
            {
            
                var getdata = (from s in dc.emp_createjobs
                               where s.jobid == int.Parse(Request.QueryString["id"].ToString())
                               select new
                               {
                                   s.jobid,
                             s.JobTitle,
                                   s.JobType,
                                   s.JobLocation,
                                   s.currency,
                                   s.salary,
                                   CompanyLogo = "../logoimage/" + s.CompanyLogo,
                                   s.Requirement ,
                                   s.Vacancy,
                                   s.CompanyDetails,
                                   s.Lastdate,
                                   s.Jobcategory,
                                   s.ExperienceLevel,
                                 s.Qualification,
                                   s.Responsibility,
                                   s.JobDescription,
                                   s.Todaydate,

                               }) .ToList();

               
                DATALst.DataSource = getdata;
                DATALst.DataBind();
            }
        }

        protected void BtnApply_Click(object sender, EventArgs e)
        {

            using (DataClasses1DataContext dc = new DataClasses1DataContext())
            {
               if (Session["user"] != null)
               {
                   // var aj = (from s in dc.AppliedJobs where s.isApplied == true select s).FirstOrDefault();
                    AppliedJob aj = new AppliedJob();
                    if(aj.isApplied!=true)
                    {
                       
                        DataListItem Data = (sender as Button).NamingContainer as DataListItem;
                        var count = (from s in dc.AppliedJobs select s).Count();
                        aj.userid = Convert.ToInt32(Session["userid"].ToString());
                        aj.jobid = int.Parse(Request.QueryString["id"]);
                        aj.fullname = (Data.FindControl("txtname") as TextBox).Text;
                        aj.email = (Data.FindControl("txtemail") as TextBox).Text;
                        aj.coverletter = (Data.FindControl("txtcover") as TextBox).Text;
                        aj.portfoliowebsite = (Data.FindControl("txtport") as TextBox).Text;
                        //aj.resume = (Data.FindControl("filResume") as FileUpload).ToString();
                        // string resumeFilePath = string.Empty;

                        aj.applicationdate =DateTime.Now;
                        // Handle file upload
                        FileUpload file = Data.FindControl("file") as FileUpload;
                        if (file.HasFile)
                        {
                            string resumeFolder = Server.MapPath("~/Resume/") +((count + 1)+ file.FileName);
                            file.PostedFile.SaveAs(resumeFolder);
                            aj.resume = "~/Resume/"+(count + 1) + file.FileName;
                        }
                        aj.isApplied = true;
                        
                        dc.AppliedJobs.InsertOnSubmit(aj);
                        dc.SubmitChanges();
                        ScriptManager.RegisterStartupScript(Page, Page.GetType(), "str", "alert('Successfully Applied for This Job..!');", true);
                        
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(Page, Page.GetType(), "str", "alert('Youve Already Applied For this Job!');", true);

                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(Page, Page.GetType(), "str", "alert('Login to Applied For this Job!');", true);

                }


            }

        }
       
    }
}
