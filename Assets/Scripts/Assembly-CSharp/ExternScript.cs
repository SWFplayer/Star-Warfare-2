using System.Runtime.InteropServices;

public class ExternScript
{

    public static string GetCFUUID()
    {
        return string.Empty;
    }


    public static string GetMacAddress()
    {
        return string.Empty;
    }

    public static string GetIDFA()
    {
        return string.Empty;
    }

    public static int GetUsedMemory()
    {
        return 0;
    }

    public static void removeNotifications()
    {
    }

    public static string GetCurrentLanguage()
    {
        return AndroidPluginScript.GetCurrentLanguage();
    }
}
