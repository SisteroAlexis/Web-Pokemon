using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using dominio;
using negocio;

namespace pokedex_web
{
    public partial class DDLEnlazadoConUpdatePanel : System.Web.UI.Page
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
                    ddltipos.DataSource = Negocio.listar();
                    ddltipos.DataTextField = "Descripcion";  //con esto le digo que dato dibuje
                    ddltipos.DataValueField = "Id"; //con esto le digo que dato guarde por atras ♥
                    ddltipos.DataBind();



                    //creo la lista de pokemon y la guardo en seccion
                    List<Pokemon> listapokemons = NegociosPokemon.listarConSP(); // esto lista de una manera especial llamando a la bd para ahorrar codigo
                    Session["listapokemons"] = listapokemons;

                    ddltipos_SelectedIndexChanged(sender, e);
                }
            }
            catch (Exception ex)
            {

                Session.Add("Error", ex);
            }
        }

        protected void ddltipos_SelectedIndexChanged(object sender, EventArgs e)
        {
            int id = int.Parse(ddltipos.SelectedItem.Value); //seleccionamos el id guardado ♥
            ddlpokemons.DataSource = ((List<Pokemon>)Session["listapokemons"]).FindAll(x => x.Tipo.Id == id);
            ddlpokemons.DataTextField = "Nombre"; // Le decimos que muestre el nombre del Pokémon al usuario
            ddlpokemons.DataValueField = "Id";    // Le decimos que guarde el ID del Pokémon por detrás
            ddlpokemons.DataBind();
        }
    }
}