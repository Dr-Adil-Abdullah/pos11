using Area11.Core.Data;
using Microsoft.Data.Sqlite;

namespace Area11.Core.Services;

/// <summary>Compile-safe bridge to the optional sale-dispute implementation.</summary>
internal static class SaleExceptionGuard
{
    public static void RequireSaleNotDisputed(Database database, SqliteConnection connection, int saleId)
    {
#if AREA11_ENABLE_SAFE_CASH_DISPUTES
        SaleExceptionService.RequireSaleNotDisputed(database, connection, saleId);
#endif
    }
}
