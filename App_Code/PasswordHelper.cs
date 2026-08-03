using System;
using System.Security.Cryptography;
using System.Text;

/// <summary>
/// Simple one-way SHA256 password hashing.
/// NOTE FOR YOUR REPORT: for a production system you would use a salted
/// hash (e.g. PBKDF2 / bcrypt) so two identical passwords don't produce
/// the same hash. SHA256 here keeps the assignment implementation simple
/// while still avoiding plain-text passwords in the database - mention
/// this as a discussed limitation in your Conclusion section.
/// </summary>
public static class PasswordHelper
{
    public static string HashPassword(string plainText)
    {
        using (SHA256 sha256 = SHA256.Create())
        {
            byte[] bytes = sha256.ComputeHash(Encoding.UTF8.GetBytes(plainText));
            StringBuilder sb = new StringBuilder();
            foreach (byte b in bytes)
                sb.Append(b.ToString("X2"));
            return sb.ToString();
        }
    }

    public static bool Verify(string plainText, string storedHash)
    {
        return string.Equals(HashPassword(plainText), storedHash, StringComparison.OrdinalIgnoreCase);
    }
}
