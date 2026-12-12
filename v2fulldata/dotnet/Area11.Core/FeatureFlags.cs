namespace Area11.Core;

/// <summary>Build-wide optional feature switches shared by Core, Desktop and Tests.</summary>
public static class FeatureFlags
{
#if AREA11_ENABLE_SAFE_CASH_DISPUTES
    public const bool Area11EnableSafeCashDisputes = true;
#else
    public const bool Area11EnableSafeCashDisputes = false;
#endif
}
