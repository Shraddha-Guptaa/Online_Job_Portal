using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Online_Job_Portal.User
{
    public partial class Profile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack)
            {
                BindUser();
                Bindprofilegrid();
            }

        }
        protected void BindUser()
        {
            using (DataClasses1DataContext dc = new DataClasses1DataContext())
            {
                if (Session["user"] != null)
                {
                    var ud = (from s in dc.Userdetails where s.userid == int.Parse(Session["userid"].ToString()) select s).FirstOrDefault();
                    lblUsername.Text = ud.username;
                    lblcountry.Text = ud.country;
                    txtname.Text = ud.name;
                    txtemail.Text = ud.email;
                    txtmobile.Text = ud.mobile.ToString();
                    txtaddress.Text = ud.address + " " + ud.state + " " + ud.country;
                    txttenthgrd.Text = ud.tenthgrd;
                    txttwelgrd.Text = ud.twelgrd;
                    txtgraduationgrd.Text = ud.graduationgrd;
                    txtpostgradgrd.Text = ud.postgradgrd;
                    txtproject.Text = ud.project;
                    txtexperience.Text = ud.experience;

                    txtSummary.Text = ud.Summary;
                    if (ud.Resume != null)
                    {
                        txtresume.Text = ud.Resume;
                    }
                    else
                    {
                        txtresume.Text = "Not Uploaded";
                        //}

                    }
                }
            }
        }


        protected void Btnedit_Click1(object sender, EventArgs e)
        {
            if (Session["user"] != null)
            {
                using (DataClasses1DataContext dc = new DataClasses1DataContext())
                {
                    Btnedit.Visible = false;
                    BtnUpdate.Visible = true;
                    Btncancel.Visible = true;
                    txtgraduationgrd.Enabled = true;
                    txtname.Enabled = true;

                    txtemail.Enabled = true;
                    txtmobile.Enabled = true;
                    txtaddress.Enabled = true;
                    txttenthgrd.Enabled = true;
                    txttwelgrd.Enabled = true;
                    txtgraduationgrd.Enabled = true;
                    txtpostgradgrd.Enabled = true;
                    txtproject.Enabled = true;
                    txtexperience.Enabled = true;
                    txtSummary.Enabled = true;
                }
            }

        }

        protected void BtnUpdate_Click(object sender, EventArgs e)
        {
            using (DataClasses1DataContext dc = new DataClasses1DataContext())
            {
                var ud = (from s in dc.Userdetails where s.userid == int.Parse(Session["userid"].ToString()) select s).FirstOrDefault();
                ud.graduationgrd = txtgraduationgrd.Text;
                ud.name = txtname.Text;
                ud.email = txtemail.Text;
                ud.mobile = long.Parse(txtmobile.Text);
                ud.address = txtaddress.Text;
                ud.tenthgrd = txttenthgrd.Text;
                ud.twelgrd = txttwelgrd.Text;
                ud.postgradgrd = txtpostgradgrd.Text;
                ud.project = txtproject.Text;
                ud.experience = txtexperience.Text;
                ud.Summary = txtSummary.Text;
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
            Btnedit.Visible = true;
            BtnUpdate.Visible = false;
            Btncancel.Visible = false;
            txtgraduationgrd.Enabled = false;
            txtresume.Enabled = false;
            lblUsername.Enabled = false;
            lblcountry.Enabled = false;
            txtname.Enabled = false;
            txtemail.Enabled = false;
            txtmobile.Enabled = false;
            txtaddress.Enabled = false;
            txttenthgrd.Enabled = false;
            txttwelgrd.Enabled = false;
            txtgraduationgrd.Enabled = false;
            txtpostgradgrd.Enabled = false;
            txtproject.Enabled = false;
            txtexperience.Enabled = false;
            txtSummary.Enabled = false;
            BindUser();
        }
        protected void Bindprofilegrid()
        {
            using (DataClasses1DataContext dc = new DataClasses1DataContext())
            {
                if (Session["user"]!=null)
                {
                    var getdata = (from em in dc.emp_createjobs
                                   join u in dc.AppliedJobs on em.jobid equals u.jobid
                                   where u.userid == int.Parse(Session["userid"].ToString())
                                   select new
                                   {
                                       em.jobid,
                                       em.JobTitle,
                                       u.applicationdate
                                   }).ToList();
                    gvprofile.DataSource = getdata;
                    gvprofile.DataBind();

                }
            }
        }
    }
}