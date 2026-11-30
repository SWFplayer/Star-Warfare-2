using UnityEngine;

public static class PlatformSwitcher
{
    private const string PrefKey = "Mod_LoginPlatform";

    public static EDevicePlatform GetPlatform()
    {
        int savedValue = PlayerPrefs.GetInt(PrefKey, (int)EDevicePlatform.ANDROID);
        return (EDevicePlatform)savedValue;
    }

    public static void SetPlatform(EDevicePlatform platform)
    {
        PlayerPrefs.SetInt(PrefKey, (int)platform);
        PlayerPrefs.Save();
        Debug.Log("[PlatformSwitcher] Platform set to: " + platform);
    }

    public static void Toggle()
    {
        EDevicePlatform current = GetPlatform();
        EDevicePlatform next = (current == EDevicePlatform.ANDROID) ? EDevicePlatform.IOS : EDevicePlatform.ANDROID;
        SetPlatform(next);
    }
}
