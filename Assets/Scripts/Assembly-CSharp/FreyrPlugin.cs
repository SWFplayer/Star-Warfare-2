using System.Runtime.InteropServices;
using UnityEngine;

public class FreyrPlugin
{
    private static GCType iVirtualCursor = GCType.GC_Unknow;

    public static void PlayFlurryVideo()
    {
    }

    public static void ShowFlurryAds()
    {
    }

    public static void ShowTapjoy()
    {
    }

    public static void MoreGame()
    {
    }

    public static void ShowChartBoost()
    {
    }

    public static void ShowAdcolony()
    {
    }

    public static void ShowFyber()
    {
    }

    public static void ShowNativeX()
    {
    }

    public static void InitAds()
    {
    }

    public static void InitFyber()
    {
    }

    public static void InitNativeX()
    {
        AndroidPluginScript.initNativeX();
    }

    public static void InitAdColony()
    {
        AndroidPluginScript.initAdColony();
    }

    public static void InitChartboost()
    {
        AndroidPluginScript.initChartboost();
    }

    public static void InitAppsFlyer()
    {
        AndroidPluginScript.initAppsFlyer();
    }

    public static void InitTapjoy()
    {
    }

    public static void InitFlurry()
    {
    }

    public static void InitYouMiVedio()
    {
    }

    public static void trackFiksuuploadCustomEvent()
    {
    }

    public static void appsflyerSetuserID(string userID)
    {
    }

    public static void appsflyertackRegistration()
    {
    }

    public static void appsflyertackpurchase(double amount, string userID)
    {
    }

    public static void appsflyerReportLv(int lv, string userID)
    {
    }

    public static void AppsFlyerTracker()
    {
    }

    public static void InitSponsorPay()
    {
    }

    public static GCType CanUseVirtualCursor()
    {
        if (iVirtualCursor == GCType.GC_Unknow)
        {

            iVirtualCursor = GCType.GC_None;

        }
        return iVirtualCursor;
    }
}

