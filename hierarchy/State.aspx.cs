using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace hierarchy
{
    public partial class State : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindState();
            }
        }

        private void BindState()
        {
            string connectionString =
                ConfigurationManager
                .ConnectionStrings["MyDbConnection"]
                .ConnectionString;

            using (SqlConnection con =
                new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT StateID, Name_E
                    FROM State
                    ORDER BY Name_E";

                using (SqlCommand cmd =
                    new SqlCommand(query, con))
                {
                    SqlDataAdapter da =
                        new SqlDataAdapter(cmd);

                    DataTable dt = new DataTable();

                    da.Fill(dt);

                    gvState.DataSource = dt;
                    gvState.DataBind();
                }
            }
        }
    }
}