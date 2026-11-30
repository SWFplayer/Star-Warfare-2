using System;
using System.IO;
using System.Text;
using UnityEngine;

public static class DeviceId
{
    private const string FileName = "androidid.dat";
    private const int Length = 8;

    private static string _cached;

    public static string GetAndroidId()
    {
        if (_cached != null)
            return _cached;

        string path = GetStoragePath();

        try
        {
            if (File.Exists(path))
            {
                string existing = File.ReadAllText(path).Trim();
                if (IsValid(existing))
                {
                    _cached = existing;
                    return _cached;
                }
            }
        }
        catch
        {
        }

        string generated = GenerateRandomId();
        try
        {
            Directory.CreateDirectory(Path.GetDirectoryName(path));
            File.WriteAllText(path, generated);
        }
        catch
        {
        }

        _cached = generated;
        return _cached;
    }

    private static string GenerateRandomId()
    {
        const int min = 0x21;
        const int max = 0x7E;
        var chars = new char[Length];
        var rng = System.Security.Cryptography.RandomNumberGenerator.Create();
        var bytes = new byte[Length];
        rng.GetBytes(bytes);
        for (int i = 0; i < Length; i++)
            chars[i] = (char)(min + (bytes[i] % (max - min + 1)));
        return new string(chars);
    }

    private static string GetStoragePath()
    {
#if ANDROID
    var ctx = Android.App.Application.Context;
    return Path.Combine(ctx.FilesDir.AbsolutePath, FileName);
#else
        return Path.Combine(Application.persistentDataPath, FileName);
#endif
    }

    private static bool IsValid(string s)
    {
        if (s == null || s.Length != Length)
            return false;
        foreach (char c in s)
        {
            if (c < 0x21 || c > 0x7E)
                return false;
        }
        return true;
    }
}
