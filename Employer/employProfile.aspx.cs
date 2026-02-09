using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Online_Job_Portal.Employer
{
    public partial class employProfile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack)
            {
                BindEmploy();
                Bindemploygrid();
                
            }
        }

        protected void BindEmploy()
        {
            using (DataClasses1DataContext dc = new DataClasses1DataContext())
            {
                if (Session["employ"] != null)
                {
                    var ud = (from s in dc.Employerdetails where s.employerid == int.Parse(Session["employerid"].ToString()) select s).FirstOrDefault();
                    lblUsername.Text = ud.name;
                    lblcountry.Text = ud.country;
                    txtname.Text = ud.name;
                    txtemail.Text = ud.email;
                    txtmobile.Text = ud.mobile.ToString();
                    txtaddress.Text = ud.address + " " + ud.state + " " + ud.country;
                    txtcompany.Text = ud.companyname;
                }
                
            }
        }

        protected void BtnUpdate_Click(object sender, EventArgs e)
        {
            using (DataClasses1DataContext dc= new DataClasses1DataContext())
            {
                var gd = (from s in dc.Employerdetails where s.employerid == int.Parse(Session["employerid"].ToString()) select s).FirstOrDefault();
                gd.name = lblname.Text;
                gd.country = lblcountry.Text;
                gd.name = txtname.Text;
                gd.email = txtemail.Text;
                gd.mobile =long.Parse(txtmobile.Text);
                gd.address = txtaddress.Text;
                gd.companyname = txtcompany.Text;
                dc.SubmitChanges();
                ScriptManager.RegisterStartupScript(Page, Page.GetType(), "str", "alert('Profile Updated Successfully..!');", true);
                Btnedit.Visible = true;
                BtnUpdate.Visible = false;
                Btncancel.Visible = false;
                Btncancel_Click(sender, e);
            }
        }

        protected void Btncancel_Click(object sender, EventArgs e)
        {
            Btncancel.Visible = false;
            BtnUpdate.Visible = false;
            Btnedit.Visible = true;
            txtemail.Enabled = false;
            txtmobile.Enabled = false;
            txtaddress.Enabled = false;
            txtcompany.Enabled = false;
            BindEmploy();
        }

        protected void Btnedit_Click(object sender, EventArgs e)
        {
            Btncancel.Visible = true;
            BtnUpdate.Visible = true;
            Btnedit.Visible = false;
            txtemail.Enabled = true;
            txtmobile. Enabled = true;
            txtaddress.Enabled = true;
            txtcompany.Enabled = true;
        }

  //      select em.IsApprove , (case when IsApprove = 1 then 'Approved' when IsApprove = 0 then 'NotApproved' else ' ' end) status
  //from emp_createjob em
        protected void Bindemploygrid()
        {
            using (DataClasses1DataContext dc = new DataClasses1DataContext())
            if(Session["employ"]!=null)
            {            
                    var a = (from s in dc.emp_createjobs
                             where s.employerid == int.Parse(Session["employerid"].ToString())
                             select new
                             {
                                 s.jobid,
                                 s.JobTitle,
                                 s.Todaydate,
                                 s.IsApprove,
                                 status = s.IsApprove == true ? "Approved" : "NotApproved"
                             }).ToList();
                    gvprofile.DataSource = a;
                    gvprofile.DataBind();
            }
        }
    }

}