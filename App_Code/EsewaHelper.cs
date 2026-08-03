using System;
using System.Collections.Generic;
using System.Net;
using System.Security.Cryptography;
using System.Text;
using System.Web.Script.Serialization;

/// <summary>
/// Helper for eSewa's ePay v2 payment gateway (sandbox/UAT environment).
///
/// Flow:
///  1. INITIATE - build a signed set of form fields and auto-post them to
///     eSewa's payment page (PaymentFormUrl). See BuildInitiationSignature.
///  2. CALLBACK - eSewa redirects the browser back to your success_url with
///     a base64-encoded "data" query param. Decode + verify it with
///     DecodeAndVerify before trusting it.
///  3. STATUS CHECK (defence in depth) - independently ask eSewa's server
///     whether the transaction actually completed, via CheckStatus, rather
///     than trusting the redirect alone (the redirect could in theory be
///     replayed/forged by a malicious user hitting success_url directly).
///
/// These are eSewa's official published UAT/test credentials
/// (developer.esewa.com.np) - fine to keep in source for a student
/// assignment demo. Swap ProductCode/SecretKey for real merchant
/// credentials and switch the URLs to the production endpoints
/// (epay.esewa.com.np / esewa.com.np) before ever taking real payments.
/// </summary>
public static class EsewaHelper
{
    public const string ProductCode = "EPAYTEST";
    public const string SecretKey = "8gBm/:&EnhH.1/q";

    public const string PaymentFormUrl = "https://rc-epay.esewa.com.np/api/epay/main/v2/form";
    public const string StatusCheckUrl = "https://rc.esewa.com.np/api/epay/transaction/status/";

    /// <summary>A unique reference eSewa uses to identify this transaction.</summary>
    public static string GenerateTransactionUuid(int orderId)
    {
        return orderId + "-" + DateTime.Now.ToString("yyyyMMddHHmmss");
    }

    public static string FormatAmount(decimal amount)
    {
        return amount.ToString("0.00");
    }

    private static string Sign(string message)
    {
        using (HMACSHA256 hmac = new HMACSHA256(Encoding.UTF8.GetBytes(SecretKey)))
        {
            byte[] hash = hmac.ComputeHash(Encoding.UTF8.GetBytes(message));
            return Convert.ToBase64String(hash);
        }
    }

    /// <summary>Signature required on the outgoing payment-initiation form.</summary>
    public static string BuildInitiationSignature(decimal totalAmount, string transactionUuid)
    {
        string message = "total_amount=" + FormatAmount(totalAmount)
                        + ",transaction_uuid=" + transactionUuid
                        + ",product_code=" + ProductCode;
        return Sign(message);
    }

    /// <summary>Decode the base64 "data" query param eSewa appends to success_url, and verify its signature.</summary>
    public static EsewaCallback DecodeAndVerify(string base64Data)
    {
        string json = Encoding.UTF8.GetString(Convert.FromBase64String(base64Data));
        JavaScriptSerializer serializer = new JavaScriptSerializer();
        Dictionary<string, object> fields = serializer.Deserialize<Dictionary<string, object>>(json);

        string signedFieldNames = fields["signed_field_names"].ToString();
        string[] orderedKeys = signedFieldNames.Split(',');

        List<string> parts = new List<string>();
        foreach (string rawKey in orderedKeys)
        {
            string key = rawKey.Trim();
            parts.Add(key + "=" + (fields.ContainsKey(key) ? fields[key].ToString() : ""));
        }
        string message = string.Join(",", parts);
        string expectedSignature = Sign(message);
        string actualSignature = fields.ContainsKey("signature") ? fields["signature"].ToString() : "";

        return new EsewaCallback
        {
            TransactionCode = fields.ContainsKey("transaction_code") ? fields["transaction_code"].ToString() : null,
            Status = fields.ContainsKey("status") ? fields["status"].ToString() : null,
            TotalAmount = fields.ContainsKey("total_amount") ? fields["total_amount"].ToString() : null,
            TransactionUuid = fields.ContainsKey("transaction_uuid") ? fields["transaction_uuid"].ToString() : null,
            ProductCode = fields.ContainsKey("product_code") ? fields["product_code"].ToString() : null,
            Signature = actualSignature,
            SignatureValid = string.Equals(expectedSignature, actualSignature, StringComparison.Ordinal)
        };
    }

    /// <summary>
    /// Server-to-server confirmation independent of the browser redirect.
    /// Always call this before marking an order paid - never trust the
    /// redirect alone, since a user could in theory hit success_url
    /// directly with a crafted "data" value.
    /// </summary>
    public static string CheckStatus(decimal totalAmount, string transactionUuid)
    {
        string url = StatusCheckUrl
                   + "?product_code=" + ProductCode
                   + "&total_amount=" + FormatAmount(totalAmount)
                   + "&transaction_uuid=" + transactionUuid;

        using (WebClient client = new WebClient())
        {
            client.Headers.Add("Accept", "application/json");
            string response = client.DownloadString(url);
            JavaScriptSerializer serializer = new JavaScriptSerializer();
            Dictionary<string, object> result = serializer.Deserialize<Dictionary<string, object>>(response);
            return result.ContainsKey("status") ? result["status"].ToString() : "UNKNOWN";
        }
    }
}

public class EsewaCallback
{
    public string TransactionCode { get; set; }
    public string Status { get; set; }
    public string TotalAmount { get; set; }
    public string TransactionUuid { get; set; }
    public string ProductCode { get; set; }
    public string Signature { get; set; }
    public bool SignatureValid { get; set; }
}
