using System;
using System.IO;
using System.Text.RegularExpressions;

namespace BophaKhmer
{
    public static class ValidationHelper
    {
        private static readonly string[] BlockedMediaExtensions =
        {
            ".mp3", ".mp4", ".wav", ".ogg", ".avi", ".mov", ".mkv", ".webm", ".m4a", ".aac", ".flac", ".wmv", ".flv"
        };

        public static bool IsValidEmail(string email)
        {
            if (string.IsNullOrWhiteSpace(email)) return false;
            return Regex.IsMatch(email, @"^[^@\s]+@[^@\s]+\.[^@\s]+$");
        }

        public static bool IsValidPhone(string phone)
        {
            if (string.IsNullOrWhiteSpace(phone)) return false;
            return Regex.IsMatch(phone, @"^[0-9+\-\s()]{7,20}$");
        }

        public static bool IsBlockedMediaFile(string fileName, string contentType = null)
        {
            if (!string.IsNullOrWhiteSpace(fileName))
            {
                string ext = Path.GetExtension(fileName).ToLowerInvariant();
                if (Array.IndexOf(BlockedMediaExtensions, ext) >= 0)
                    return true;
            }

            if (!string.IsNullOrWhiteSpace(contentType))
            {
                string mime = contentType.Trim().ToLowerInvariant();
                if (mime.StartsWith("audio/") || mime.StartsWith("video/"))
                    return true;
            }

            return false;
        }

        public static bool IsValidFileType(string fileName, string contentType = null)
        {
            if (string.IsNullOrWhiteSpace(fileName)) return false;
            if (IsBlockedMediaFile(fileName, contentType)) return false;

            string ext = Path.GetExtension(fileName).ToLowerInvariant();
            string[] allowed = { ".pdf", ".doc", ".docx", ".jpg", ".jpeg", ".png" };
            return Array.IndexOf(allowed, ext) >= 0;
        }

        public static bool IsValidImageFile(string fileName, string contentType = null)
        {
            if (string.IsNullOrWhiteSpace(fileName)) return false;
            if (IsBlockedMediaFile(fileName, contentType)) return false;

            string ext = Path.GetExtension(fileName).ToLowerInvariant();
            string[] allowedImages = { ".jpg", ".jpeg", ".png", ".gif", ".webp" };
            return Array.IndexOf(allowedImages, ext) >= 0;
        }

        public static bool IsValidImageUrl(string url)
        {
            if (string.IsNullOrWhiteSpace(url)) return false;
            url = url.Trim();

            string cleanUrl = url.Split('?')[0].Split('#')[0].ToLowerInvariant();
            foreach (string ext in BlockedMediaExtensions)
            {
                if (cleanUrl.EndsWith(ext)) return false;
            }

            if (url.StartsWith("~/", StringComparison.OrdinalIgnoreCase) ||
                url.StartsWith("/", StringComparison.OrdinalIgnoreCase))
            {
                return true;
            }

            return Uri.TryCreate(url, UriKind.Absolute, out Uri uriResult)
                   && (uriResult.Scheme == Uri.UriSchemeHttp || uriResult.Scheme == Uri.UriSchemeHttps);
        }

        public static bool IsAtLeastAge(DateTime dateOfBirth, int minAge = 18)
        {
            DateTime today = DateTime.Today;
            if (dateOfBirth.Date > today) return false;
            return dateOfBirth.Date <= today.AddYears(-minAge);
        }
    }
}