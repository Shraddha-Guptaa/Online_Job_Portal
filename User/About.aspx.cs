using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Online_Job_Portal.User
{
    public partial class About : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            var profilelogo = Master.FindControl("profilelogo") as System.Web.UI.HtmlControls.HtmlAnchor;
            if(Session["user"]!=null)
            {

                profilelogo.Visible = true;
            }
        }
    }
}