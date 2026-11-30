using UnityEngine;

public class DeviceCaps
{
	public enum Capbility
	{
		Low = 0,
		General = 1,
		Middle = 2,
		High = 3
	}

	public static Capbility GetCapbility()
	{
		return Capbility.High;
	}
}
