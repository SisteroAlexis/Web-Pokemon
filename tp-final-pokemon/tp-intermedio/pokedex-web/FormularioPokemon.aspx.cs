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
    public partial class FormularioPokemon : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //Verificacion si sos admin. Si no lo sos no podes estar aca

            if (!(Seguridad.EsAdmin(Session["Trainee"])))
            {
                Session.Add("Error", "Se requiere permisos de administrador para accceder a esta  página");
                Response.Redirect("Error.aspx");
            }

            //Verifico si estoy modificando un pokemon y cargo sus datos.
            txtId.Enabled = false;
            ElementoNegocio tipo = new ElementoNegocio();
            try
            {



                //configuracion inicial!!! ver si lo dejo como maxi con 
                //ElementosNegocio dentro del if y agrego una lista con procedimientos almacenados.
                if (!IsPostBack)
                {
                    ddlTipo.DataSource = tipo.listar();
                    ddlTipo.DataValueField = "Id";
                    ddlTipo.DataTextField = "Descripcion";
                    ddlTipo.DataBind();

                    ddlDebilidad.DataSource = tipo.listar();
                    ddlDebilidad.DataValueField = "Id";
                    ddlDebilidad.DataTextField = "Descripcion";
                    ddlDebilidad.DataBind();
                }


                //configuracion si estamos modificando
                if (Request.QueryString["Id"] != null && !IsPostBack)
                {
                    //voy a la bd y me traigo el pokemon filtrando por el Id
                    PokemonNegocio negocio = new PokemonNegocio();
                    List<Pokemon> lista = negocio.listar(Request.QueryString["Id"].ToString());
                    Pokemon seleccionado = lista[0];

                    //Precargar todos los campos con el pokemon seleccionado

                    txtId.Text = seleccionado.Id.ToString();
                    txtNumero.Text = seleccionado.Numero.ToString();
                    txtNombre.Text = seleccionado.Nombre.ToString();
                    txtDescipcion.Text = seleccionado.Descripcion.ToString();
                    txtImagen.Text = seleccionado.UrlImagen.ToString();

                    //ddl ya precargados
                    ddlTipo.SelectedValue = seleccionado.Tipo.Id.ToString();
                    ddlDebilidad.SelectedValue = seleccionado.Debilidad.Id.ToString();

                    txtImagen_TextChanged(sender, e);

                    if (seleccionado.Activo == false)
                    { btnInactivar.Text = "Reactivar"; }

                }


            }
            catch (Exception ex)
            {

                Session.Add("Error", ex.ToString());
                //redireccion a pantalla de error o un mini desplegable (lo vemos mas adelante) --> decidi usar la pantalla de error 
            }

        }

        protected void Vista_previa_Click(object sender, EventArgs e)
        {
            try
            {
              
                imgPre.ImageUrl = txtImagen.Text;
                imgPre.Visible = true;
                panel.Visible = false;
                lblPreNombre.Text = txtNombre.Text;
                lblPreNumero.Text = txtNumero.Text;
            }
            catch (Exception ex)
            {

                Session.Add("Error", ex);
            }
        }

        protected void aceptar_Click(object sender, EventArgs e)
        {
            Pokemon pokemon = new Pokemon();
            PokemonNegocio negocio = new PokemonNegocio();
            try
            {
                pokemon.Numero = int.Parse(txtNumero.Text);
                pokemon.Nombre = txtNombre.Text;
                pokemon.Descripcion = txtDescipcion.Text;
                pokemon.UrlImagen = txtImagen.Text;

                pokemon.Tipo = new Elemento();
                pokemon.Tipo.Id = int.Parse(ddlTipo.SelectedValue);
                pokemon.Debilidad = new Elemento();
                pokemon.Debilidad.Id = int.Parse(ddlTipo.SelectedValue);

                if (Request.QueryString["Id"] != null)
                {
                    pokemon.Id = int.Parse(Request.QueryString["Id"].ToString());
                    negocio.modificarConSP(pokemon);
                } //hacer una validacion futuramente
                else { negocio.agregar(pokemon); }


                Response.Redirect("CartasPoke.aspx", false); //se le agrega el false por el tema de la navegacion
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void txtImagen_TextChanged(object sender, EventArgs e)
        {
            imgPre.ImageUrl = txtImagen.Text;
            imgPre.Visible = true;
            panel.Visible = false;
        }

        protected void btnInactivar_Click(object sender, EventArgs e)
        {
            PokemonNegocio negocio = new PokemonNegocio();
            try
            {
                if (btnInactivar.Text != "Reactivar")
                {

                    negocio.eliminarLogico(int.Parse(txtId.Text));
                    Response.Redirect("ListaP.aspx");
                }


                if (btnInactivar.Text == "Reactivar")
                {
                    negocio.Reactivar(int.Parse(txtId.Text));
                    Response.Redirect("ListaP.aspx");
                }
            }
            catch (Exception ex)
            {

                Session.Add("Error", ex);
            }
        }

        protected void btnEliminar_Click(object sender, EventArgs e)
        {
            PokemonNegocio negocio = new PokemonNegocio();

            try
            {
                negocio.eliminar(int.Parse(txtId.Text));

                Response.Redirect("ListaP.aspx");
            }
            catch (Exception ex)
            {

                Session.Add("Error", ex);
            }
            finally
            {

            }
        }
    }
}