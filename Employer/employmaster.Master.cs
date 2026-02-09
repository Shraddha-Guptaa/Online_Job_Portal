using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;

namespace Online_Job_Portal.Employer
{
    public partial class employmaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if(Session["employ"]!=null)
            {
                profilelogo.Visible = true;
                profilelogo.HRef = "employProfile.aspx";
                navRegisterButton.Visible = false;
               
                
            }
        }

       
    }
}