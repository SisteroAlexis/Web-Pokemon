using negocio;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace pokedex_web
{
    public partial class EjemplosDeDropDownList : System.Web.UI.Page
    {
        
        protected void Page_Load(object sender, EventArgs e)
        {
            ElementoNegocio Negocio = new ElementoNegocio();
            try
            {
                if (!IsPostBack)
                {

                    ddlPokemons.DataSource = Negocio.listar();
                    ddlPokemons.DataBind();
                }
            }
            catch (Exception ex)
            {

                Session.Add("Error", ex);
            }
        }

    }
}