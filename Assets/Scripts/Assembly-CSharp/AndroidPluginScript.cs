using UnityEngine;

public class AndroidPluginScript
{
    public static int GetLanguage()
    {
        return 6;
    }

    public static string GetMacAddress()
    {
        return DeviceId.GetAndroidId();
    }

    public static string GetAndroidId()
    {
        return DeviceId.GetAndroidId();
    }

    public static void GetIsVideoRebirth(bool VideoRebirth)
    {
        if (!IsPC())
        {
        }
        else
        {
            Debug.Log("GetIsVideoRebirth");
        }
    }

    public static bool IsReadyAdcolony()
    {
        return true;
    }

    public static void InitAds()
    {
        if (!IsPC())
        {
        }
        else
        {
            Debug.Log("InitAds");
        }
    }

    public static void AppsFlyerTracker()
    {
        if (!IsPC())
        {
        }
        else
        {
            Debug.Log("AppsFlyerTracker");
        }
    }

    public static void appsflyertackRegistration()
    {
        if (!IsPC())
        {
        }
        else
        {
            Debug.Log("AppsflyertackRegistration");
        }
    }

    public static void CallTapjoyOfferWall()
    {
        if (!IsPC())
        {
        }
        else
        {
            Debug.Log("CallTapjoyOfferWall");
        }
    }

    public static void GetTapJoyPoints()
    {
        if (!IsPC())
        {
        }
        else
        {
            Debug.Log("GetTapJoyPoints");
        }
    }

    public static void ShowTapjoyDialog(int num)
    {
        if (!IsPC())
        {
        }
        else
        {
            Debug.Log("ShowTapjoyDialog");
        }
    }

    public static void ShowNativeXDialog(int num)
    {
        if (!IsPC())
        {
        }
        else
        {
            Debug.Log("ShowNativeXDialog");
        }
    }

    public static void CallFlurryAds()
    {
        if (!IsPC())
        {
        }
        else
        {
            Debug.Log("CallFlurryAds");
        }
    }

    public static void CallSponsorPayOfferWall()
    {
        if (!IsPC())
        {
        }
        else
        {
            Debug.Log("CallSponsorPayOfferWall");
        }
    }

    public static void CallAdcolonyVideo()
    {
        if (!IsPC())
        {
        }
        else
        {
            Debug.Log("CallAdcolonyVideo");
        }
    }

    public static void CallAdcolonyRewardVideo()
    {
        if (!IsPC())
        {
        }
        else
        {
            Debug.Log("CallAdcolonyRewardVideo");
        }
    }

    public static void CallNativeXAds()
    {
        if (!IsPC())
        {
        }
        else
        {
            Debug.Log("CallNativeXAds");
        }
    }

    public static string GetCurrentLanguage()
    {
        return "en";
    }

    public static bool IsPC()
    {
        return Application.platform == RuntimePlatform.OSXEditor || Application.platform == RuntimePlatform.WindowsPlayer || Application.platform == RuntimePlatform.WindowsEditor || Application.platform == RuntimePlatform.OSXPlayer || Application.platform == RuntimePlatform.LinuxEditor || Application.platform == RuntimePlatform.LinuxPlayer;
    }

    public static int GetRandom(int randomMax)
    {
        int num = Random.Range(0, randomMax);
        Debug.Log("Random Count = " + num);
        return num;
    }

    public static int CheckDevice()
    {
        return 1;
    }

    public static bool isCheckNvsyscaps()
    {
        return true;
    }

    public static int GetVersionType()
    {
        return 1;
    }

    public static void ShowAppUrl(int type)
    {
        if (!IsPC())
        {
        }
        else
        {
            Debug.Log("ShowAppUrl");
        }
    }

    public static void initNativeX()
    {
        if (!IsPC())
        {
        }
        else
        {
            Debug.Log("initNativeX");
        }
    }

    public static void initAdColony()
    {
        if (!IsPC())
        {
        }
        else
        {
            Debug.Log("initAdColony");
        }
    }

    public static void initChartboost()
    {
        if (!IsPC())
        {
        }
        else
        {
            Debug.Log("initChartboost");
        }
    }

    public static void initAppsFlyer()
    {
        if (!IsPC())
        {
        }
        else
        {
            Debug.Log("initAppsFlyer");
        }
    }
}
