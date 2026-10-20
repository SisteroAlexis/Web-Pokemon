using dominio;
using negocio;
using System;
using System.Collections.Generic;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace pokedex_web
{
    public partial class ListaP : System.Web.UI.Page
    {
        // ERROR Y SOLUCIÓN 1: Mantenemos el estado de FiltroAvanzado en ViewState o Session.
        // Un booleano común C# pierde su estado en cada PostBack.
        public bool FiltroAvanzado
        {
            get
            {
                return ViewState["FiltroAvanzado"] != null ? (bool)ViewState["FiltroAvanzado"] : false;
            }
            set
            {
                ViewState["FiltroAvanzado"] = value;

            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {

            if (!(Seguridad.EsAdmin(Session["Trainee"])))
            {
                Session.Add("Error", "Se requiere permisos de administrador para accceder a esta  página");
                Response.Redirect("Error.aspx");
            }

            PokemonNegocio negocio = new PokemonNegocio();
            if (!IsPostBack)
            {
                Session.Add("listaPokemon", negocio.listarConSP2());
                dgvPokemon.DataSource = Session["listaPokemon"];
                dgvPokemon.DataBind();

                if (dgvPokemon.Rows.Count > 0)
                {
                    dgvPokemon.HeaderRow.TableSection = TableRowSection.TableHeader;
                }

                dgvPokemon.BackColor = Color.DarkSalmon;
            }
        }

        protected void dgvPokemon_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            PokemonNegocio negocio = new PokemonNegocio();
            dgvPokemon.PageIndex = e.NewPageIndex;

            dgvPokemon.DataSource = negocio.listarConSP2();
            dgvPokemon.DataBind();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;
            string id = btn.CommandArgument;
            Response.Redirect("FormularioPokemon.aspx?Id=" + id);
        }

        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            Response.Redirect("FormularioPokemon.aspx");
        }

        protected void dgvPokemon_SelectedIndexChanged(object sender, EventArgs e)
        {
            string id = dgvPokemon.SelectedDataKey.Value.ToString();
            Response.Redirect("FormularioPokemon.aspx?Id=" + id);
        }

        protected void txtFiltroRapido_TextChanged(object sender, EventArgs e)
        {
            // este filtro no necesita ir a bd, filtra directamente de la lista en pantalla.
            List<Pokemon> lista = (List<Pokemon>)Session["listaPokemon"];
            List<Pokemon> listaFiltrada = lista.FindAll(x => x.Nombre.ToUpper().Contains(txtFiltroRapido.Text.ToUpper()));

            dgvPokemon.DataSource = listaFiltrada;
            dgvPokemon.DataBind();
        }

        protected void btnBuscar_Click(object sender, EventArgs e)
        {
            // Lógica de búsqueda avanzada
            PokemonNegocio negocio = new PokemonNegocio();
            try
            {
                bool estado = false;
                if (ddlEstado.Text.ToString()=="Activo")
                {
                    estado = true;
                }
                dgvPokemon.DataSource = negocio.filtrar(ddlCampo.Text.ToString(),ddlCriterio.Text.ToString(),txtFiltro.Text.ToString(),estado);
                dgvPokemon.DataBind();
                
            }
            catch (Exception ex)
            {
                Session.Add("Error",ex);
                throw;
            }
        }

        protected void ccb_CheckedChanged(object sender, EventArgs e)
        {
            CheckBox chk = (CheckBox)sender;
            // Guardamos el estado directo en la propiedad que maneja el ViewState
            FiltroAvanzado = chk.Checked;
        }

        protected void ddlCampo_SelectedIndexChanged(object sender, EventArgs e)
        {
            // ERROR Y SOLUCIÓN 2: Limpiamos los ítems anteriores para no duplicar ni mezclar opciones
            ddlCriterio.Items.Clear();

            if (ddlCampo.SelectedItem.ToString() == "Numero")
            {
                ddlCriterio.Items.Add("Igual a");
                ddlCriterio.Items.Add("Mayor a");
                ddlCriterio.Items.Add("Menor a");
            }
            else if (ddlCampo.SelectedItem.ToString() == "Nombre" || ddlCampo.SelectedItem.ToString() == "Tipo")
            {
                ddlCriterio.Items.Add("Contiene");
                ddlCriterio.Items.Add("Comienza con");
                ddlCriterio.Items.Add("Termina con");
            }
        }
    }
}