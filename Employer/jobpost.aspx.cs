using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.IO;
using System.Web.UI.WebControls;

namespace Online_Job_Portal.Employer
{
    public partial class jobpost : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack)
            {
                var navRegisterButton = Master.FindControl("navRegisterButton") as System.Web.UI.HtmlControls.HtmlAnchor;
                navRegisterButton.InnerHtml = "Log Out";

              
            }
        }

        protected void Btnsave_Click(object sender, EventArgs e)
        {
            using (DataClasses1DataContext dcdc = new DataClasses1DataContext())
            {
                if (Session["employ"] != null)
                {
                    var count = (from s in dcdc.emp_createjobs select s).Count();
                    emp_createjob dc = new emp_createjob();

                    dc.JobTitle = txtjobtitle.Text;
                    dc.JobLocation = ddllocation.SelectedItem.Text;
                    dc.Jobcategory = ddlcategory.SelectedItem.Text;
                    dc.ExperienceLevel = ddlexperience.SelectedItem.Text;
                    dc.JobType = ddljobtype.SelectedItem.Text;
                    dc.Vacancy = int.Parse(txtvacancy.Text);
                    dc.currency = ddlcurrency.SelectedItem.Text;
                    dc.salary = int.Parse(txtsalary.Text);
                    dc.Lastdate = Convert.ToDateTime(txtdateline.Text);
                    dc.CompanyName = txtcompany.Text;
                    dc.CompanyWebsite = txtwebsite.Text;
                    dc.Requirement = txtrequire.Text;
                    dc.Email = txtemail.Text;
                    dc.Qualification = txtQuali.Text;
                    dc.comp_Address = txtaddress.Text;
                    dc.Country = ddlcountry.SelectedItem.Text;
                    dc.Responsibility = txtresponsible.Text;
                    dc.CompanyDetails = txtcompanydetail.Text;
                    dc.JobDescription = txtdes.Text;
                    dc.Todaydate = DateTime.Now;
                    dc.employerid = int.Parse(Session["employerid"].ToString());
                    dc.IsApprove = false;
                    string path = Server.MapPath("~/logoimage/" + ((count + 1) + file.FileName));
                    file.PostedFile.SaveAs(path);
                    dc.CompanyLogo = (count + 1) + file.FileName;
                    //file.SaveAs(Server.MapPath("../logoimage/")+Path.GetFileName(file.FileName));
                    // dc.CompanyLogo = Path.GetFileName(file.FileName);
                    dcdc.emp_createjobs.InsertOnSubmit(dc);
                    dcdc.SubmitChanges();
                    clear();
                    lblMsg.Visible = true;
                    lblMsg.Text = "Information Submitted Successfully.";

                }
                else
                {
                    ScriptManager.RegisterStartupScript(Page, Page.GetType(), "str", "alert('Please Login for posting..');", true);
                }
            }
        }
        protected void clear()
        {
            txtjobtitle.Text = ddlcategory.SelectedItem.Text = ddljobtype.SelectedItem.Text = txtvacancy.Text = ddlcurrency.SelectedItem.Text =
                txtsalary.Text = txtdateline.Text =txtcompany.Text = txtwebsite.Text = ddlcurrency.SelectedItem.Text = txtemail.Text = 
                txtQuali.Text =txtrequire.Text= txtaddress.Text = ddlcountry.SelectedItem.Text = ddllocation.SelectedItem.Text = txtresponsible.Text 
                = txtcompanydetail.Text =ddlexperience.SelectedItem.Text= txtdes.Text = " ";
        }
        
    }
}