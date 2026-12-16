using dominio;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using static System.Windows.Forms.VisualStyles.VisualStyleElement.ListView;

namespace negocio
{
    public class TraineeNegocio
    {
     
        //metodo mio para agregar un nuevo usuario en la paguina web
        public void agregar(trainee nuevo)
        {
            AccesoDatos datos = new AccesoDatos();

            //Id (automatico BD)
            //Email txtEmail (ingresado por el formulario)
            //Pass  txtPass (ingresado por el formulario)
            //Admin False por defecto

            //nombre //apellido //fechaNacimiento // ImagenPerfil

            try
            {
                datos.setearConsulta("Insert into USERS (email,pass,admin) values (@email,@pass,0)");
                datos.setearParametro("@email",nuevo.Email);
                datos.setearParametro("@pass", nuevo.Pass);
                datos.ejecutarAccion();

            }
            catch (Exception ex)
            {
                throw ex;
            }
            finally
            {
                datos.cerrarConexion();
            }
        }


        //metodo que usa maxi, es diferente el lo hace como un metodo INT
        //mi metodo es util pero siempre es util saber algo nuevo
        public int insertarNuevo(trainee nuevo)
        {
            // Id(automatico BD)
            //Email txtEmail (ingresado por el formulario)
            //Pass  txtPass (ingresado por el formulario)
            //Admin False por defecto

            //nombre //apellido //fechaNacimiento // ImagenPerfil (no es necesario cargarlos)

            AccesoDatos datos = new AccesoDatos();
            try
            {
                //creamos un nuevo procedimiento en la BD
                datos.setearProcedimiento("insertarNuevo");
                datos.setearParametro("@email" , nuevo.Email);
                datos.setearParametro("@pass", nuevo.Pass);
                //aca vamos crear un nuevo metodo para AccesoDatos para leer apropiadamente la devolucion del entero
                return datos.ejecutarAccionScalar();
                //el return de arriba regresa un entero, correspondiente al numero de ID del nuevo usuario
            }
            catch (Exception ex)
            {

                throw ex;
            }
            finally
            {
                datos.cerrarConexion();
            }

            
        }



        //metodo para logearse de maxi. Verificamos que el usuario existe y cual es su rango (user--admin)
        public bool Logeo(trainee trainee) //los objetos en c# se manejan por referencia,es una pluss xD(nada de & y * c y c++ hdp...)
        {

            AccesoDatos datos = new AccesoDatos();

            try
            {
                datos.setearConsulta("Select id ,email, pass , admin from USERS where email =@email and pass =@pass");
                datos.setearParametro("@email",trainee.Email);
                datos.setearParametro("@pass",trainee.Pass);
                datos.ejecutarLectura();
                if (datos.Lector.Read())
                {
                    trainee.Id = (int)datos.Lector["id"];
                    trainee.Admin = (bool)datos.Lector["admin"];
                    return true;
                }
                else
                {
                    return false;
                }
              
            }
            catch (Exception ex)
            {

                throw ex;
            }
            finally
            {
                datos.cerrarConexion();
            }
        }

        public trainee ObtenerPorId(int id)
        {
            AccesoDatos datos = new AccesoDatos();
            try
            {
                datos.setearConsulta("SELECT id, email, nombre, apellido, fechaNacimiento, admin, imagenPerfil FROM USERS WHERE id = @id");
                datos.setearParametro("@id", id);
                datos.ejecutarLectura();

                if (!datos.Lector.Read())
                    return null;

                return new trainee
                {
                    Id = Convert.ToInt32(datos.Lector["id"]),
                    Email = datos.Lector["email"] == DBNull.Value ? null : Convert.ToString(datos.Lector["email"]),
                    Nombre = datos.Lector["nombre"] == DBNull.Value ? null : Convert.ToString(datos.Lector["nombre"]),
                    Apellido = datos.Lector["apellido"] == DBNull.Value ? null : Convert.ToString(datos.Lector["apellido"]),
                    FechaNacimiento = datos.Lector["fechaNacimiento"] == DBNull.Value
                        ? (DateTime?)null
                        : Convert.ToDateTime(datos.Lector["fechaNacimiento"]),
                    Admin = datos.Lector["admin"] != DBNull.Value && Convert.ToBoolean(datos.Lector["admin"]),
                    ImagenPerfil = datos.Lector["imagenPerfil"] == DBNull.Value ? null : Convert.ToString(datos.Lector["imagenPerfil"])
                };
            }
            finally
            {
                datos.cerrarConexion();
            }
        }

        public void modificar(trainee usuario)
        {
            AccesoDatos datos = new AccesoDatos();
            try
            {
                datos.setearConsulta("update USERS set nombre = @nombre, apellido = @apellido, fechaNacimiento = @fechaNacimiento, ImagenPerfil = @ImagenPerfil where id = @id");
                datos.setearParametro("@nombre", usuario.Nombre);
                datos.setearParametro("@apellido", usuario.Apellido);
                datos.setearParametro("@fechaNacimiento", usuario.FechaNacimiento.HasValue
                    ? (object)usuario.FechaNacimiento.Value
                    : DBNull.Value);
                datos.setearParametro("@ImagenPerfil", usuario.ImagenPerfil != null ? (object)usuario.ImagenPerfil : DBNull.Value);
                datos.setearParametro("@id", usuario.Id);
                datos.ejecutarAccion();
            }
            catch (Exception)
            {

                throw;
            }
            finally
            {
                datos.cerrarConexion();
            }


        }
    }
}
