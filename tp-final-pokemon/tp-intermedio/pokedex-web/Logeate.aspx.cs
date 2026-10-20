using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace pokedex_web
{
    public partial class Logeate : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            //esta linea 
            if (Session["Error"]==null && Session["trainee"]==null)
            {
                Session.Add("Error", "Debes logearte para ingresar");
                Response.Redirect("Error.aspx", false);
            }
            
        }

        protected void btnAdmin_Click(object sender, EventArgs e)
        {
            Response.Redirect("SosAdmin.aspx",false);
        }
    }
}