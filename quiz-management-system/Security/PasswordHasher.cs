using System;
using System.Security.Cryptography;

namespace QuizManagementSystem.Security
{
    public static class PasswordHasher
    {
        private const int Iterations = 600000;
        private const int SaltLength = 16;
        private const int HashLength = 32;
        private const string Prefix = "pbkdf2-sha256$600000$";

        public static string Hash(string password)
        {
            using (var generator = new Rfc2898DeriveBytes(password, SaltLength, Iterations, HashAlgorithmName.SHA256))
            {
                var key = generator.GetBytes(HashLength);
                return Prefix + Convert.ToBase64String(generator.Salt) + "$" + Convert.ToBase64String(key);
            }
        }

        public static bool Verify(string password, string stored)
        {
            if (stored == null || !stored.StartsWith(Prefix, StringComparison.Ordinal))
                return false;

            var fields = stored.Substring(Prefix.Length).Split('$');
            if (fields.Length != 2)
                return false;

            try
            {
                var salt = Convert.FromBase64String(fields[0]);
                var expected = Convert.FromBase64String(fields[1]);
                if (salt.Length != SaltLength || expected.Length != HashLength)
                    return false;

                using (var generator = new Rfc2898DeriveBytes(password, salt, Iterations, HashAlgorithmName.SHA256))
                {
                    var actual = generator.GetBytes(HashLength);
                    int difference = 0;
                    for (int i = 0; i < HashLength; i++)
                        difference |= actual[i] ^ expected[i];

                    return difference == 0;
                }
            }
            catch (FormatException)
            {
                return false;
            }
        }
    }
}
