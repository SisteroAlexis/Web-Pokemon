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
    }
}