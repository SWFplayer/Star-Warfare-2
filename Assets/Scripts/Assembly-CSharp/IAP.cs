using System.Runtime.InteropServices;

public class IAP
{
    public static int sPurchaseStatus = -1;

    public static void NowPurchaseProduct(string productId, string productCount)
    {
        AndroidIAPPluginScript.CallPurchaseProduct(productId);
    }

    public static int purchaseStatus(object stateInfo)
    {
        return AndroidIAPPluginScript.GetPurchaseStatus();
    }

    public static void NowRestoreProduct()
    {
        AndroidIAPPluginScript.GetRestorePurchse();
    }

    public static void provideContent()
    {
        AndroidIAPPluginScript.ProvideContent();
    }

    public static void userCanceled()
    {
        AndroidIAPPluginScript.UserCanceled();
    }

    public static void InitIAP()
    {
    }

    public static string GetIAPMithril()
    {
        return string.Empty;
    }

    public static void RegisterIAP()
    {
    }

    public static void AddPVPProductID(string productId)
    {
    }

    public static void AddMithrilProductID(string productId)
    {
    }

    public static void AddPackageProductID(string productId)
    {
    }

    public static void GetProductInfo(byte type)
    {
    }

    public static void DisableICloud()
    {
    }
}

