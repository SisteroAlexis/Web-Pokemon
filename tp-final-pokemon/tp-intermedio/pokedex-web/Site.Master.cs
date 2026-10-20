using negocio;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace pokedex_web
{
    public partial class Site : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            //valido las paguinas que si se pueden cargar aunque no estes loggeado.
            if (!(this.Page is PracticaLog) && !(this.Page is CartasPoke) && !(this.Page is Default) && !(this.Page is Reguistrate)) 
                //4 por ahora agregar && + page para mas

            {   //Validamos que hay un usuario logeado
                if (!(Seguridad.SesionActiva(Session["trainee"])))
                {
                    Response.Redirect("PracticaLog.aspx", false);
                }
            }
        }
    }
}