using dominio;
using negocio;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace pokedex_web
{
    public partial class DesplegablePreSelec : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            ElementoNegocio Negocio = new ElementoNegocio();
            PokemonNegocio NegociosPokemon = new PokemonNegocio();
            try
            {
                if (!IsPostBack)
                {
                    //dibujo el primer ddl con los tipos de pokemon
                    ddlTipo.DataSource = Negocio.listar();
                    ddlTipo.DataTextField = "Descripcion";  //con esto le digo que dato dibuje
                    ddlTipo.DataValueField = "Id"; //con esto le digo que dato guarde por atras ♥
                    ddlTipo.DataBind();




                }
            }
            catch (Exception ex)
            {

                Session.Add("Error", ex);
            }
        }

        protected void btnAceptar_Click(object sender, EventArgs e)
        {
            string id = txtTipo.Text;
            ddlTipo.SelectedIndex = ddlTipo.Items.IndexOf(ddlTipo.Items.FindByValue(id));

            //a esto le falta una buena validacion ya que da error facilmente con valores no pre cargados y con letras
        }
    }
}