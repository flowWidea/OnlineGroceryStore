using System;
using System.Web.UI;

/// <summary>
/// Reusable order-status badge. Set the Status property (e.g. via
/// databinding: Status='&lt;%# Eval("Status") %&gt;') and it renders a
/// coloured label. Used on Member/OrderHistory.aspx and Admin/ManageOrders.aspx
/// so the status colour scheme only has to be defined in one place.
/// </summary>
public partial class Controls_OrderStatusBadge : UserControl
{
    public string Status { get; set; }

    protected void Page_Load(object sender, EventArgs e)
    {
        lblStatus.Text = FriendlyText(Status);

        string color;
        switch (Status)
        {
            case "Delivered": color = "#2e7d32"; break;
            case "OutForDelivery": color = "#f9a825"; break;
            case "Cancelled": color = "#c62828"; break;
            default: color = "#757575"; break; // Pending
        }

        badgeSpan.Style["background"] = color;
        badgeSpan.Style["color"] = "#fff";
        badgeSpan.Style["padding"] = "3px 8px";
        badgeSpan.Style["border-radius"] = "12px";
        badgeSpan.Style["font-size"] = "0.8em";
    }

    private string FriendlyText(string status)
    {
        if (status == "OutForDelivery") return "Out for Delivery";
        return status;
    }
}
