using negocio;
using System;
using System.Collections.Generic;
using System.Drawing;
using System.Linq;
using System.Runtime.InteropServices;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace pokedex_web
{
    public partial class ListaP : System.Web.UI.Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            PokemonNegocio negocio = new PokemonNegocio();
            if (!IsPostBack)
            {
                dgvPokemon.DataSource = negocio.listarConSP();
                dgvPokemon.DataBind();

                // Esto obliga a ASP.NET a renderizar <thead> y <tbody> en la tabla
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

            dgvPokemon.DataSource = negocio.listarConSP();
            dgvPokemon.DataBind();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            // 1. Tomamos el botón que disparó el evento
            Button btn = (Button)sender;

            // 2. Extraemos el Id que guardamos en el CommandArgument
            string id = btn.CommandArgument;

            // 3. Redirigimos al formulario pasando el ID por la URL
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
    }
}