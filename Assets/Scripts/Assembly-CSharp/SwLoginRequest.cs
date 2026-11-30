using UnityEngine;

public class SwLoginRequest : WWWRequest
{
	protected const string LOGIN_SERVER_PORT = "10365";

	protected string LOGIN_SERVER_ADDRESS
	{
		get
		{
			string text = "124.232.150.72";
			text = "sw2.freyrgames.com";
			return text + ":10365";
		}
	}

	protected string Device
	{
		get
		{
			return SystemInfo.deviceModel;
		}
	}

	protected string OS
	{
		get
		{
			return SystemInfo.operatingSystem;
		}
	}

	protected EDevicePlatform Platform
	{
		get
		{
            if (Application.platform == RuntimePlatform.Android)
            {
                return EDevicePlatform.ANDROID;
            }
            else if (Application.platform == RuntimePlatform.OSXEditor
                  || Application.platform == RuntimePlatform.WindowsPlayer
                  || Application.platform == RuntimePlatform.WindowsEditor
                  || Application.platform == RuntimePlatform.OSXPlayer
                  || Application.platform == RuntimePlatform.LinuxEditor
                  || Application.platform == RuntimePlatform.LinuxPlayer)
            {
                return PlatformSwitcher.GetPlatform();
            }
            else
            {
                return EDevicePlatform.IOS;
            }
        }
	}

	public override void OnTimeOut()
	{
		UIMsgBox.instance.ShowConfirmMessage(LocalizationManager.GetInstance().GetString("LOC_MESSEGE_7"));
	}

	public override void OnResponseError()
	{
		UIMsgBox.instance.ShowConfirmMessage(LocalizationManager.GetInstance().GetString("LOC_MESSEGE_7"));
	}
}
