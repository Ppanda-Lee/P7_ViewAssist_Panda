using System;
using System.ComponentModel;
using System.Runtime.InteropServices;
using System.Text;

namespace P7Tools
{
    /// <summary>
    /// Minimal Windows Credential Manager access for the generic credential
    /// used by build.ps1 to hold the APK signing keystore password.
    /// </summary>
    public static class WindowsCredential
    {
        private const uint CRED_TYPE_GENERIC = 1;
        private const uint CRED_PERSIST_LOCAL_MACHINE = 2;
        private const int ERROR_NOT_FOUND = 1168;

        [StructLayout(LayoutKind.Sequential, CharSet = CharSet.Unicode)]
        private struct CREDENTIAL
        {
            public uint Flags;
            public uint Type;

            [MarshalAs(UnmanagedType.LPWStr)]
            public string TargetName;

            [MarshalAs(UnmanagedType.LPWStr)]
            public string Comment;

            public System.Runtime.InteropServices.ComTypes.FILETIME LastWritten;
            public uint CredentialBlobSize;
            public IntPtr CredentialBlob;
            public uint Persist;
            public uint AttributeCount;
            public IntPtr Attributes;

            [MarshalAs(UnmanagedType.LPWStr)]
            public string TargetAlias;

            [MarshalAs(UnmanagedType.LPWStr)]
            public string UserName;
        }

        [DllImport("advapi32.dll", EntryPoint = "CredReadW", CharSet = CharSet.Unicode, SetLastError = true)]
        private static extern bool CredReadW(string target, uint type, uint flags, out IntPtr credential);

        [DllImport("advapi32.dll", EntryPoint = "CredWriteW", CharSet = CharSet.Unicode, SetLastError = true)]
        private static extern bool CredWriteW(ref CREDENTIAL credential, uint flags);

        [DllImport("advapi32.dll", EntryPoint = "CredDeleteW", CharSet = CharSet.Unicode, SetLastError = true)]
        private static extern bool CredDeleteW(string target, uint type, uint flags);

        [DllImport("advapi32.dll")]
        private static extern void CredFree(IntPtr buffer);

        public static string ReadPassword(string target)
        {
            IntPtr ptr;
            if (!CredReadW(target, CRED_TYPE_GENERIC, 0, out ptr))
            {
                int err = Marshal.GetLastWin32Error();
                if (err == ERROR_NOT_FOUND) return null;
                throw new Win32Exception(err);
            }

            try
            {
                CREDENTIAL cred = (CREDENTIAL)Marshal.PtrToStructure(ptr, typeof(CREDENTIAL));
                if (cred.CredentialBlob == IntPtr.Zero || cred.CredentialBlobSize == 0) return "";
                byte[] bytes = new byte[cred.CredentialBlobSize];
                Marshal.Copy(cred.CredentialBlob, bytes, 0, (int)cred.CredentialBlobSize);
                return Encoding.Unicode.GetString(bytes);
            }
            finally
            {
                CredFree(ptr);
            }
        }

        public static string ReadUsername(string target)
        {
            IntPtr ptr;
            if (!CredReadW(target, CRED_TYPE_GENERIC, 0, out ptr))
            {
                int err = Marshal.GetLastWin32Error();
                if (err == ERROR_NOT_FOUND) return null;
                throw new Win32Exception(err);
            }

            try
            {
                CREDENTIAL cred = (CREDENTIAL)Marshal.PtrToStructure(ptr, typeof(CREDENTIAL));
                return cred.UserName;
            }
            finally
            {
                CredFree(ptr);
            }
        }

        public static void Write(string target, string username, string password)
        {
            byte[] blob = Encoding.Unicode.GetBytes(password ?? "");
            GCHandle handle = GCHandle.Alloc(blob, GCHandleType.Pinned);
            try
            {
                CREDENTIAL cred = new CREDENTIAL();
                cred.Type = CRED_TYPE_GENERIC;
                cred.TargetName = target;
                cred.Comment = "P7_VA APK signing keystore";
                cred.CredentialBlobSize = (uint)blob.Length;
                cred.CredentialBlob = handle.AddrOfPinnedObject();
                cred.Persist = CRED_PERSIST_LOCAL_MACHINE;
                cred.UserName = username;

                if (!CredWriteW(ref cred, 0))
                {
                    throw new Win32Exception(Marshal.GetLastWin32Error());
                }
            }
            finally
            {
                handle.Free();
            }
        }

        public static void Delete(string target)
        {
            if (!CredDeleteW(target, CRED_TYPE_GENERIC, 0))
            {
                int err = Marshal.GetLastWin32Error();
                if (err != ERROR_NOT_FOUND) throw new Win32Exception(err);
            }
        }
    }
}
