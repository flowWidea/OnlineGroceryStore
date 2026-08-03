using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

/// <summary>
/// Centralised ADO.NET helper. Every page/user-control talks to the
/// database through this class instead of opening its own SqlConnection,
/// which keeps connection handling and error handling consistent.
/// </summary>
public static class DBHelper
{
    private static string ConnString
    {
        get { return ConfigurationManager.ConnectionStrings["GroceryDBConnection"].ConnectionString; }
    }

    /// <summary>Run a SELECT and get the results back as a DataTable.</summary>
    public static DataTable ExecuteQuery(string sql, params SqlParameter[] parameters)
    {
        DataTable dt = new DataTable();
        using (SqlConnection conn = new SqlConnection(ConnString))
        using (SqlCommand cmd = new SqlCommand(sql, conn))
        {
            if (parameters != null) cmd.Parameters.AddRange(parameters);
            using (SqlDataAdapter da = new SqlDataAdapter(cmd))
            {
                da.Fill(dt);
            }
        }
        return dt;
    }

    /// <summary>Run an INSERT/UPDATE/DELETE. Returns number of rows affected.</summary>
    public static int ExecuteNonQuery(string sql, params SqlParameter[] parameters)
    {
        using (SqlConnection conn = new SqlConnection(ConnString))
        using (SqlCommand cmd = new SqlCommand(sql, conn))
        {
            if (parameters != null) cmd.Parameters.AddRange(parameters);
            conn.Open();
            return cmd.ExecuteNonQuery();
        }
    }

    /// <summary>Run a query that returns a single value (e.g. COUNT, a new identity, SUM).</summary>
    public static object ExecuteScalar(string sql, params SqlParameter[] parameters)
    {
        using (SqlConnection conn = new SqlConnection(ConnString))
        using (SqlCommand cmd = new SqlCommand(sql, conn))
        {
            if (parameters != null) cmd.Parameters.AddRange(parameters);
            conn.Open();
            return cmd.ExecuteScalar();
        }
    }
}
