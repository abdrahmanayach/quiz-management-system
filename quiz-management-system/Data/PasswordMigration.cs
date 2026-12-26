using System;
using System.Data;
using System.Data.SqlClient;
using QuizManagementSystem.Security;

namespace QuizManagementSystem.Data
{
    internal static class PasswordMigration
    {
        private static readonly object MigrationLock = new object();
        private static bool completed;

        internal static void EnsureReady()
        {
            lock (MigrationLock)
            {
                if (completed)
                    return;

                Run();
                completed = true;
            }
        }

        internal static void Run()
        {
            using (var connection = Database.CreateConnection())
            {
                connection.Open();
                using (var transaction = connection.BeginTransaction())
                {
                    if (NeedsMigration(connection, transaction))
                    {
                        ConvertAccounts(connection, transaction);
                        using (var rename = new SqlCommand(
                            "EXEC sys.sp_rename N'dbo.users.password', N'password_hash', N'COLUMN'",
                            connection, transaction))
                        {
                            rename.ExecuteNonQuery();
                        }
                    }

                    transaction.Commit();
                }
            }
        }

        private static bool NeedsMigration(SqlConnection connection, SqlTransaction transaction)
        {
            const string sql = @"
                DECLARE @status int;
                EXEC @status = sys.sp_getapplock @Resource = 'QuizPasswordMigration',
                    @LockMode = 'Exclusive', @LockOwner = 'Transaction', @LockTimeout = 25000;
                IF @status < 0 THROW 50001, 'Could not lock the account schema.', 1;
                SELECT CASE
                    WHEN COL_LENGTH('dbo.users', 'password_hash') IS NOT NULL
                        AND COL_LENGTH('dbo.users', 'password') IS NULL THEN 0
                    WHEN COL_LENGTH('dbo.users', 'password') IS NOT NULL
                        AND COL_LENGTH('dbo.users', 'password_hash') IS NULL THEN 1
                    ELSE -1 END";

            using (var command = new SqlCommand(sql, connection, transaction))
            {
                int state = (int)command.ExecuteScalar();
                if (state < 0)
                    throw new InvalidOperationException("Check the users table and run database/setup.sql.");

                return state == 1;
            }
        }

        private static void ConvertAccounts(SqlConnection connection, SqlTransaction transaction)
        {
            const string select = @"SELECT TOP (1) id, [password] FROM dbo.users WITH (TABLOCKX, HOLDLOCK)
                                     WHERE @last IS NULL OR id > @last ORDER BY id";
            const string update = "UPDATE dbo.users SET [password] = @hash WHERE id = @id";

            using (var next = new SqlCommand(select, connection, transaction))
            using (var save = new SqlCommand(update, connection, transaction))
            {
                var last = next.Parameters.Add("@last", SqlDbType.Int);
                last.Value = DBNull.Value;
                var id = save.Parameters.Add("@id", SqlDbType.Int);
                var hash = save.Parameters.Add("@hash", SqlDbType.VarChar, 255);
                while (true)
                {
                    using (var reader = next.ExecuteReader())
                    {
                        if (!reader.Read())
                            return;

                        id.Value = reader.GetInt32(0);
                        hash.Value = PasswordHasher.Hash(reader.GetString(1));
                    }

                    save.ExecuteNonQuery();
                    last.Value = id.Value;
                }
            }
        }
    }
}

