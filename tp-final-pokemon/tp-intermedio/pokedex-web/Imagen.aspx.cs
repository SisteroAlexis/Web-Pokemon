using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace pokedex_web
{
    public partial class Imagen : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnAceptar_Click(object sender, EventArgs e)
        {
            precarga.ImageUrl = txtTipo.Text;
        }

        protected void txtTipo_TextChanged(object sender, EventArgs e)
        {
            precarga.ImageUrl = txtTipo.Text;
        }
    }
}