using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace pokedex_web
{
    public partial class Error : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            // Verificamos si hay un error guardado en la Sesión
            if (Session["Error"] != null)
            {
                // Extraemos la excepción o el mensaje
               
                lblMensaje.Text = Session["Error"].ToString();
            }
            else
            {
                lblMensaje.Text = "Se ha producido un error indeterminado en la aplicación.";
            }
        }
    }
}