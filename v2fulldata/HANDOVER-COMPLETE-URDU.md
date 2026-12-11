# Area11A Version 2 — مکمل اردو ہینڈ اوور

> **یہ handover ایک نئے AI ایجنٹ کے لیے خود کفیل رہنمائی ہے۔** اسے پچھلی گفتگو کا خلاصہ سمجھ کر نہیں، بلکہ project کی موجودہ فائلوں، project documents، سابقہ read-only checks اور صارف کی واضح corrections کے ساتھ پڑھیں۔
>
> **اس دستاویز کی تاریخ:** 2026-11-30 (Arena session کی system date)۔  
> **اس فائل میں Git commands نہیں چلائے گئے۔** Git/remote کی معلومات نیچے آخری پہلے سے کیے گئے read-only check کی ہیں، تازہ live check نہیں۔  
> **اہم:** source میں موجود ہونا، compiler/build میں کامیاب ہونا، Windows پر چلنا، اور صارف کی عملی منظوری چار الگ باتیں ہیں۔ جہاں ثبوت نہیں، وہاں “غیر مصدقہ” لکھا ہے۔

## 1. حیثیت کے لیبل اور نئے ایجنٹ کے لیے پہلے اصول

اس فائل میں یہ لیبل استعمال ہوتے ہیں:

- **[تصدیق شدہ — ورکنگ ٹری]**: موجودہ workspace میں فائل یا code دیکھا گیا۔ یہ runtime/build کی ضمانت نہیں۔
- **[تصدیق شدہ — سابقہ read-only check]**: پہلے کی گئی کمانڈ/موازنہ سے ثابت؛ اس handover کو لکھتے وقت دوبارہ Git نہیں چلایا گیا۔
- **[یوزر کی تصحیح]**: صارف کا واضح دیا ہوا fact/expected value؛ اگر workspace سے الگ ثابت نہ ہو تو اسے اسی حیثیت سے رکھیں۔
- **[ماخذ موجود، runtime غیر مصدقہ]**: code/tests/docs ہیں، مگر اس workspace پر test یا Windows قبولیت ثابت نہیں۔
- **[نامعلوم/دستیاب نہیں]**: فہرست یا ثبوت نہیں ملا؛ خالی جگہ خود سے پُر نہ کریں۔

**نئے ایجنٹ کے قواعد:** پہلے یہی handover اور حوالہ شدہ docs پڑھیں؛ پھر اصل source/tests دیکھ کر اپنی مختصر read-only حالت دیں؛ مبہم business rule ہو تو پہلے پوچھیں؛ صارف کی اجازت کے بغیر code، migration، permission، test count، release، commit یا push تبدیل نہ کریں۔ فائلیں delete/reset/clean نہ کریں، conflicts خود حل نہ کریں، force-push یا merge نہ کریں۔ اس session کی branch Arena سے مقرر ہے؛ `feature/supervisor-policy` بنانے/اس پر جانے کا دعویٰ نہ کریں۔

## 2. Area11A کیا ہے

Area11A دکان کے مالی اور انتظامی کاموں کے لیے Windows desktop application ہے۔ Solution کے بنیادی حصے:

- `dotnet/Area11.Core/`: business rules، services، models، SQLite data/migrations، permissions، ledger اور validation۔
- `dotnet/Area11.Desktop/`: WPF screens، code-behind، ViewModels، Windows printer/installer integrations۔
- `dotnet/Area11.Tests/`: xUnit tests؛ source میں tests موجود ہونا test run کا ثبوت نہیں۔
- `tools/`: Windows build/test/run scripts اور source/static checks۔
- اہم کاروباری شعبے: POS/sales، customer credit/khata، purchases/supplier payable، returns اور no-bill PR، cash drawer/shift، Safe ledger، wallets/online payments، stock، alerts، reports، audit، backup/restore، import/export اور sync transport۔

**Architecture کا مختصر مطلب:** Core میں مالی/اجازت کے قواعد ہیں؛ Desktop UI انہیں استعمال کرتی ہے؛ tests زیادہ تر SQLite test database پر قواعد چیک کرتے ہیں۔ Windows UI/driver/physical device کی قبولیت الگ ہے۔ Supabase transport کی موجودگی live cloud/sync کامیابی ثابت نہیں کرتی۔

## 3. آخری معلوم repository حالت — یہ تازہ Git check نہیں

یہ معلومات پہلے کیے گئے read-only Git check کے مطابق محفوظ کی گئی ہیں؛ اس دستاویز کو بنانے کے دوران Git نہیں چلایا گیا۔

- برانچ: `arena/5ed934d6-area11a`، Arena status `active`۔
- آخری معلوم `HEAD`: `a9145490af02631d1d296124ea6aad1f377f4dea`۔
- پچھلی explicit `git fetch origin` کے بعد آخری معلوم remote tip `origin/arena/5ed934d6-area11a`: `fce17b381628f1708f5e60d185a82f9c1ff046ba` (`fce17b3`)۔ اسے موجودہ live tip نہ کہیں؛ تازہ جانچ نہیں ہوئی۔
- پچھلے read-only check میں کھلا merge/rebase/cherry-pick/revert یا conflict نہیں تھا؛ staged files صفر تھیں۔
- ورکنگ ٹری صاف نہیں تھا؛ اسے reset، clean یا overwrite نہ کریں۔

### Status count اور 26-path فرق

آخری معلوم counts:

```text
git status --short                              = 424 output lines
'^ M'                                            = 228
'^??'                                            = 196
git status --short --untracked-files=all        = 456 output lines
individual untracked files                      = 228
```

Default short status مکمل untracked directories کو ایک `?? directory/` سطر میں سمیٹتا ہے۔ `designs/layouts-9/` میں 14 اور `designs/pos-search-layouts/` میں 20 فائلیں ہیں؛ 34 اصل files دو directory lines کی جگہ لیتی ہیں، اس لیے expanded view میں **32 سطروں** کا اضافہ ہوتا ہے۔ اس بنا پر 424 output lines کو 424 فائلیں نہ سمجھیں۔

چھ root-level untracked artifacts اس وقت موجود تھے:

```text
area11a-workspace-full.zip
area11a-workspace-fixed.zip
merge-state-backup.patch
test-total.txt
untracked-state-backup.tar.gz
worktree-state-backup.patch
```

صارف کا بتایا ہوا پرانا شمار: **450 paths = 11 supervisor + 14 mixed + 425 unrelated**۔ 424 status lines اس 450 کی فہرست نہیں۔ Expanded status 456 ہے؛ اگر چھ اوپر والے artifacts پرانی project-path گنتی میں شامل نہیں تھے تو `456 - 6 = 450` بنتا ہے۔ اصل 450-path manifest موجود نہیں، اس لیے “26 گم شدہ فائلیں” یا ان کی فہرست گھڑنا منع ہے۔

## 4. Backup اور دستیاب project snapshots

صارف کی ہدایت کے مطابق `ac16f59` کی وجہ کی دوبارہ تفتیش نہ کریں؛ صرف دستیاب مواد محفوظ رکھیں۔ پہلے کیا گیا ایک check یہ تھا:

```text
ac16f59f29f4d6e03ea149741742743aaba96670: GONE
backup/ac16f59: اس checkout کے tags میں نہیں ملا
backup/reconstructed-2026-12-10: اس checkout کے tags میں نہیں ملا
91c5d2d: اس checkout میں commit کے طور پر resolve نہیں ہوا
```

یہ موجودہ Arena checkout کی آخری معلوم حالت ہے؛ صارف کی اپنی مشین پر refs کا دعویٰ نہیں۔

- `area11a-workspace-full.zip`: موجودہ وقت کے پہلے check میں 41,315,022 bytes؛ سابقہ/پہلے snapshot۔
- `area11a-workspace-fixed.zip`: سابقہ وقت کے check میں 41,315,181 bytes؛ اس وقت کے workspace کا updated project snapshot، source-level compiler-error fixes سمیت۔
- سابقہ ZIP generation میں `.git`، local database/log/cache/build outputs اور ZIPs خود شامل نہیں تھے؛ اس لیے یہ Git clone/history نہیں ہیں۔
- `area11a-workspace-fixed.zip` میں یہ handover فائل شامل نہیں، کیونکہ یہ ZIP اس handover سے پہلے بنی تھی۔ دونوں ZIP untracked تھیں؛ انہیں Git میں شامل نہ کریں۔

## 5. بڑے فیچر کام — کیا موجود ہے، کیا ثابت نہیں

نیچے کے خلاصے موجودہ workspace اور repository کی handoff/progress/feature reports سے ہیں۔ تاریخی CI URLs مختلف مخصوص commits کے ہیں؛ وہ موجودہ dirty working tree کی build/test verification نہیں۔

| کام | موجودہ معلومات اور حد |
|---|---|
| Roman Portion 1 — Safe foundation | Safe models/service اور migration 060 سے متعلق code/docs/tests موجود۔ physical Windows acceptance الگ ہے۔ |
| Roman Portion 2 — لازمی ابتدائی owner password | dedicated service/UI/tests کی documentation موجود؛ موجودہ tree پر Windows run اس handover سے ثابت نہیں۔ |
| Roman Portion 3 — durable operation identity | operation identity model/service/migration 040 اور tests موجود؛ source changes کو build-verified نہ کہیں۔ |
| Roman Portion 4 — cash routes | کئی payment/cash routes اور identity flows کے code/tests/docs ہیں؛ historical CI notes موجود، اس handover میں rerun نہیں ہوئے۔ |
| Roman/16-part roadmap | `docs/REMAINING-16-PORTIONS-URDU.md` منصوبہ ہے، کامیابی کی ضمانت نہیں۔ اس کے حصے اور بعد کی handoff updates میں فرق ہو سکتا ہے؛ موجودہ code/test evidence سے ملا کر پڑھیں۔ |
| Parts A–H | repo docs میں A: original/shelf price، B: company sheet/buttons/reps، C: customer/supplier New buttons، D: customer place، E: supplier edit، F: supplier city، G: multi-photo/edit، H: statement date flows درج ہیں۔ source/tests اور historical CI claims موجود؛ اس checkout پر test execution ثابت نہیں۔ |
| Dashboard / stock boxes | `HANDOFF.md` میں dashboard buttons اور stock-box view work درج ہے؛ source موجود۔ دستاویزات میں مختلف test counts/commit labels ہیں، اس لیے ان تاریخی CI counts کو موجودہ build نہ کہیں۔ |
| POS / search / cart | search layouts، cart quantity، original/discount/final values، line pricing اور clear button جیسے کام کے docs/tests موجود۔ اصل PC/WPF acceptance بعض reports میں کھلی ہے۔ |
| Alerts | occurrences، snooze، identity/local-state اور migration 056–058 سے متعلق code/docs/tests موجود؛ historical alert behavior کو current runtime test نہ سمجھیں۔ |
| Migration 059 | partner contacts اور place external ID۔ |
| Import/Export | workbook/import/export اور related access controls کے source/docs/tests موجود؛ live data acceptance الگ۔ |
| People Hub | Customers/Suppliers/Doctors/Recovery کے tabs، profile cards اور permissions کے historical code notes ہیں؛ ہر UI route کی موجودہ acceptance الگ چیک کریں۔ |
| Returns / PR | bill-linked returns، quarantine اور provisional/no-bill returns، online refund accounting کے code/models/tests/docs موجود؛ current run نہیں۔ |
| Migration 060–062 | 060: Safe cash ledger؛ 061: linked financial corrections؛ 062: sale void/disputes۔ 062 موجودہ supervisor worktree میں untracked تھی، remote file نہیں۔ |
| Version | `BuildInfo` میں `0.175.2 Lagoon`, `#286E76`, release date `2026-11-30` دیکھا گیا؛ یہ version metadata ہے، اس handover پر build ہونے کا ثبوت نہیں۔ |

**اہم source references:** `HANDOFF.md`, `TAKEOVER.md`, `INCOMPLETE-WORK-HANDOFF.md`, `docs/PROGRESS.md`, `docs/CURRENT-STATUS-AND-EVIDENCE-URDU.md`, `docs/REMAINING-16-PORTIONS-URDU.md`, `docs/OWNER-DECISIONS.md`, `docs/AREA11-MASTER-SPEC.md`۔ پرانی/بڑی docs میں تاریخ، branch، expected count اور completion labels کا تضاد موجود ہو سکتا ہے؛ ہر سطر کو اسی version/commit کا ثبوت سمجھیں، موجودہ حالت نہیں۔

### موجودہ status docs کا اہم تضاد

`docs/CURRENT-STATUS-AND-EVIDENCE-URDU.md` اور `HANDOFF.md` میں تاریخیں، release/CI counts، commit IDs اور test inventories مختلف ہیں؛ بعض entries system date سے آگے کی تاریخیں بھی رکھتی ہیں۔ انہیں خاموشی سے ایک timeline نہ بنائیں۔ اس handover کے snapshot کے لیے:

- branch/HEAD/live remote values اوپر **آخری سابقہ Git check** کے طور پر ہیں۔
- Arena میں .NET build/tests نہیں چلے۔
- Windows CI کا پرانا URL/نتیجہ اسی linked commit کا تاریخی evidence ہے؛ dirty current workspace کا نہیں۔
- current source count اور test-runner expected الگ نیچے درج ہیں۔

## 6. Supervisor policy: گیارہ فائلیں اور موجودہ blockers

### فائلوں کی حالت

| فائل | آخری معلوم حالت | remote سے موازنہ / کام |
|---|---|---|
| `dotnet/Area11.Core/Data/Migrations/062_sale_void_disputes.sql` | untracked، موجود | remote پر نہیں؛ supervisor migration code نظر آتا ہے |
| `dotnet/Area11.Core/Models/SaleExceptionModels.cs` | untracked، موجود | remote پر نہیں؛ dispute/void models نظر آتے ہیں |
| `dotnet/Area11.Core/Services/SaleExceptionService.cs` | untracked، موجود | remote پر نہیں؛ approval/dispute service نظر آتی ہے |
| `dotnet/Area11.Tests/SaleExceptionTests.cs` | untracked، موجود | remote پر نہیں؛ 14 source cases count ہوئے |
| `dotnet/Area11.Core/Services/PermissionService.cs` | `HEAD` کے مقابلے میں modified دکھائی گئی | live remote کے content سے برابر؛ اسے local supervisor diff نہ کہیں |
| `dotnet/Area11.Core/Services/PermissionDocumentation.cs` | `HEAD` کے مقابلے میں modified دکھائی گئی | live remote کے content سے برابر؛ اسے local supervisor diff نہ کہیں |
| `dotnet/Area11.Core/Services/SaleHistoryService.cs` | tracked، modified | remote سے مختلف؛ supervisor/history work نظر آتا ہے |
| `dotnet/Area11.Core/Models/SaleHistoryModels.cs` | tracked، modified؛ **نئی نہیں** | remote سے مختلف؛ +11/−0 line count |
| `dotnet/Area11.Desktop/ViewModels/SaleHistoryViewModel.cs` | tracked، modified | remote سے مختلف؛ +341/−1 |
| `dotnet/Area11.Desktop/Views/SaleHistoryView.xaml` | tracked، modified | remote سے مختلف؛ +175/−1 |
| `dotnet/Area11.Desktop/Views/SettingsView.xaml` | tracked، modified | remote سے مختلف؛ +4/−6؛ supervisor اور credit-limit sections الگ ہنکس ہیں |

پانچ shared files کا مجموعی remote diff **+546 / −11** تھا۔ `PermissionService.cs` اور `PermissionDocumentation.cs` worktree-vs-remote برابر تھے، اگرچہ پرانی `HEAD` پر ان کی status `M` تھی۔

### Code میں دکھائی دینے والا policy intent

- Supervisor authority per-person grant ہونی چاہیے؛ Manager rank سے خودکار grant نہیں۔
- Void کی approval modes، amount threshold اور cross-shift/disputed approvals کے models/service/tests موجود ہیں۔ `LargeVoidThresholdPaisa = 1,000,000` (Rs 10,000) source میں دیکھا گیا۔
- seller اپنی sale approve نہیں کر سکتا؛ service/test میں self-approval block کا ارادہ ہے۔
- overdue dispute کے لیے model میں 30-day dual approval flag، Supervisor approval اور Owner resolution کے tests موجود ہیں۔
- service append-only/audit-aware records کا ارادہ بتاتی ہے؛ source/tests کو runtime proof نہ کہیں۔
- `SettingsView.xaml` میں customer credit-limit statement تقریباً لائن 374؛ permission/Sale Supervisor explanations تقریباً لائن 628–695۔ supervisor hunk اور credit-limit hunk الگ رکھیں۔

### Supervisor feature کے compile blockers

`PermissionService.cs`/`PermissionDocumentation.cs` remote سے برابر ہیں، لیکن `Modules` میں نئی keys نہیں ملیں؛ نئی supervisor files ان ناموں کا حوالہ دیتی ہیں:

```text
Modules.SalesSupervisor
Modules.SalesVoidRequest
Modules.SalesVoidApproveSame
Modules.SalesVoidApproveLarge
Modules.SalesVoidApproveCross
Modules.SalesDisputeRaise
Modules.SalesDisputeResolve
```

Static checker نے انہیں missing references کہا تھا۔ Permission files کو خود سے بدلنے کے بجائے پہلے صارف سے طے کریں کہ یہ keys کس طرح شامل ہوں۔

## 7. طے شدہ business decisions — مختصر glossary

یہ code/docs میں نظر آنے والی نیت ہے؛ ہر ایک کی runtime تصدیق نہیں:

- **Cash/Shift:** جسمانی cash راستے کو open drawer/shift کے ساتھ جوڑنا؛ noncash card/online/credit کو cash movement نہ بنانا۔ `CashShiftGuard.cs` اور shift services متعلقہ مقامات ہیں۔
- **Safe:** balance append-only ledger سے؛ opening count اور الگ verifier؛ variance count خود Safe balance نہیں بدلتا؛ cash movement shift کے ساتھ۔
- **Credit limit:** موجودہ UI/Spec میں customer limit hard posting rule ہے؛ limit بدلنے کی permission اور bill کو over-limit سے روکنا الگ قواعد ہیں۔ credit-limit UI کو supervisor diff میں نہ ملائیں۔
- **Advance/Expense:** cash یا online طریقہ الگ؛ online wallet entry اور supplier/customer book کا ملاپ ضروری۔ Part 5 docs/tests میں آگے کی تفصیل ہے۔
- **POS split:** ایک bill میں cash/online/card/credit portions؛ ہر portion اپنی ledger/shift semantics کے مطابق۔ `SplitPaymentTests.cs` relevant ہے۔
- **Purchases:** online wallet outflow، supplier payment، paid/due اور cash-shift rules الگ مگر transaction-consistent ہوں۔
- **PR:** no-bill/provisional return کا الگ permanent record؛ بعد میں link/cancel کے اثرات stock/return ledger میں ایک بار۔
- **Online refund:** pending promise کو paid نہ کہیں؛ wallet سے اصل رقم نکلنے کا الگ `WriteOnlineRefund` قدم۔
- **Return offset:** customer credit reduction اور cash/online/product refund کی allocation مختلف ہے؛ `ReturnService` اور tests سے اصل formula پڑھیں، اندازہ نہ لگائیں۔
- **Void/dispute:** approval mode/threshold، seller self-approval block، dispute escalation، append-only audit؛ customer-wide freeze کا دعویٰ نہ کریں جب تک source اسی کو نہ کہے۔
- **Permission matrix:** page access، financial visibility، cash permission، sensitive action grant الگ ہیں؛ role/title اکیلا ہر permission نہیں۔
- **Rollout:** docs میں all-route/privacy/physical acceptance کی حدود ہیں؛ کسی historical test کو مکمل rollout certification نہ کہیں۔

اہم فیصلہ ریکارڈ: `docs/OWNER-DECISIONS.md`۔ اس میں D-125 تا D-163 اور دوسرے فیصلے ہیں؛ موجودہ status/نسخے سے ملا کر پڑھیں، ہر entry کو موجودہ اجازت نہ سمجھیں۔

## 8. مکمل source map اور migrations

### Core files

- Sales/bill: `dotnet/Area11.Core/Services/SaleService.cs`, `SaleHistoryService.cs`
- Identity: `OperationIdentityService.cs`, `dotnet/Area11.Core/Models/OperationIdentityModels.cs`
- Safe/cash: `SafeCashService.cs`, `dotnet/Area11.Core/Models/SafeCashModels.cs`, `CashShiftGuard.cs`, `ShiftService.cs`
- Sale exception: `SaleExceptionService.cs`, `dotnet/Area11.Core/Models/SaleExceptionModels.cs`
- Returns/PR: `ReturnService.cs`, `ProvisionalReturnService.cs`, `dotnet/Area11.Core/Models/ReturnModels.cs`
- Purchases/wallets: `PurchaseService.cs`, `OnlineLedgerService.cs`, `OnlineTransferService.cs`
- Permissions: `PermissionService.cs`, `PermissionDocumentation.cs`
- App composition: `dotnet/Area11.Desktop/AppServices.cs`

### Migration landmarks

`dotnet/Area11.Core/Data/Migrations/` میں 040–062 کے اہم milestones:

- 040 operation identity
- 041 unit quantity step
- 042 POS search layout
- 043 company representatives
- 044 places/customer place
- 045 supplier place/limit
- 046 starter cities
- 047 company doctors
- 048 shift handover acceptance
- 049 shift leave records
- 050 online money foundation
- 051 shift difference settlements
- 052/053 refund-note work; 054 online refund legacy/tag support
- 055 shift settlement tag
- 056 alert occurrences
- 057 expiry-batch snooze
- 058 alert legacy identity markers
- 059 partner contacts/place external ID
- 060 Safe cash ledger
- 061 linked financial corrections
- 062 sale void/disputes

Migration list `find dotnet/Area11.Core/Data/Migrations -maxdepth 1 -type f` سے پڑھیں؛ migration order/old DB restore کے بغیر نئی migration نہ بنائیں۔

### Desktop / tests / tools

- ViewModels: `dotnet/Area11.Desktop/ViewModels/`
- Views: `dotnet/Area11.Desktop/Views/`
- Tests: `dotnet/Area11.Tests/`
- Static checks: `tools/check_repo.py`
- Windows test launcher: `tools/RUN-TESTS.cmd`
- App launch: `START-AREA11.bat`
- Installer: `tools/install/Area11.iss`

## 9. اہم screens اور action locations

| Screen/action | Path |
|---|---|
| POS/counter | `dotnet/Area11.Desktop/Views/PosView.xaml`, `ViewModels/PosViewModel.cs` |
| Sale History، wide void/dispute | `Views/SaleHistoryView.xaml`, `ViewModels/SaleHistoryViewModel.cs` |
| Staff permission / Supervisor grant | `Views/SettingsView.xaml`, `ViewModels/SettingsViewModel.cs` |
| Customers | `Views/CustomersView.xaml` |
| Suppliers / supplier edit | `Views/SuppliersView.xaml` |
| Recovery | `Views/RecoveryView.xaml` |
| Returns / quarantine | `Views/ReturnsView.xaml` |
| Provisional/no-bill returns (PR) | `Views/ProvisionalView.xaml` |
| Shift | `Views/ShiftView.xaml` |
| Safe | `Views/SafeCashView.xaml`, `ViewModels/SafeCashViewModel.cs` |
| Reports | `Views/ReportsView.xaml` |
| Audit / black box | `Views/AuditView.xaml` |
| Import/Export | `Views/ImportExportView.xaml` |
| Wallets | `Views/WalletsWindow.xaml`, `ViewModels/WalletsViewModel.cs` |

Screen file ہونا حقیقی Windows click/driver/permission acceptance نہیں۔

## 10. اس سیشن کے source changes، tests اور باقی errors

### Source-level کام جو کیا گیا

یوزر کے بتائے ہوئے 8 source diagnostics کے لیے:

1. `OperationIdentityService` میں SafeCash کے چار names شامل کیے: `OperationSafeOpeningCreate`, `OperationSafeVarianceCount`, `OperationSafeVarianceResolve`, `OperationCashMovementCreate`۔
2. `VerificationQuestion` میں ان operations کے سوالات شامل کیے۔
3. `OperationIdentityTests.cs` میں ہر نئے سوال کا assertion شامل کیا۔
4. `SaleService.cs` میں duplicated helper block ہٹایا؛ `BillIdentity`, `TrimSaleIdentityNote`, `ReplayCommittedSale`, `RefusedSale` کی ایک implementation رکھی۔

Targeted source checks پاس ہوئے؛ tree-sitter نے اس وقت 611 C# فائلیں بغیر grammar error parse کیں۔ یہ compiler verification نہیں۔

### موجودہ معلوم unresolved diagnostics

- `dotnet/Area11.Core/Services/PurchaseService.cs` lines 446 اور 469 پر `method` local overlapping scope میں دوبارہ declare ہے؛ static checker نے `CS0136/CS0128` کہا۔ اسے supervisor کام سمجھ کر نہ بدلیں۔
- `ReturnsViewModel`، `_services.Returns.PendingOnlineRefunds(...)` call کرتا ہے مگر `ReturnService` میں method نہیں ملا۔
- `SafeCashViewModel`، `_services.SafeCash` call کرتا ہے مگر `AppServices` میں SafeCash property/registration نہیں ملا۔
- `ProvisionalReturnService`، `OperationIdentityService.OperationProvisionalReturnCreate` reference کرتا ہے مگر declaration نہیں ملا۔
- supervisor work کے `Modules.*` identifiers اوپر درج ہیں اور permission service میں موجود نہیں ملے۔
- گزشتہ custom `tools/check_repo.py` run میں 104 findings تھیں؛ ان میں missing references کے علاوہ UI/source contract findings بھی ہیں۔ انہیں 104 compiler errors نہ کہیں، مگر unresolved references کو نظرانداز بھی نہ کریں۔
- `tools/check_repo.py` پہلے C# grammar mode کے ساتھ 611 files parse کرنے میں 0 grammar errors دکھا چکا؛ build/test کا بدل نہیں۔

### Build/test حقیقت

Arena Linux میں `dotnet` اور Windows `cmd.exe` دستیاب نہیں تھے۔ `dotnet build` اور `dotnet test` کی کوشش `dotnet: command not found` سے رکی۔ Windows والا `tools\RUN-TESTS.cmd` نہیں چلا۔ اس لیے اس working tree پر **کوئی .NET test pass/fail result نہیں**۔

## 11. Test count: remote، supervisor-only، اور موجودہ combined tree

پچھلے source scan میں `Fact + InlineData` کے مطابق:

| ذریعہ | test files | source cases | مطلب |
|---|---:|---:|---|
| آخری معلوم live remote | 225 | 4,729 | remote source inventory، test execution نہیں |
| موجودہ combined working tree | 228 | 4,761 | source inventory، test execution نہیں |
| فرق | +3 test files | +32 | file-wise breakdown نیچے |

```text
SaleExceptionTests.cs          +14  (supervisor کی 11 فائلوں میں)
PurchaseCreditLimitTests.cs     +9  (supervisor کی 11 میں نہیں)
SafeCashTests.cs                +6  (supervisor کی 11 میں نہیں)
SplitPaymentTests.cs             +3  (supervisor کی 11 میں نہیں)
```

- صارف کی تصحیح کے مطابق supervisor-only branch expectation: **4,729 + 14 = 4,743**، نہ کہ 4,766۔ یہ expected source scope ہے، actual Windows run نہیں۔
- موجودہ combined workspace کے اضافی 18 cases credit-limit، SafeCash اور split-payment test files میں ہیں۔ 14 mixed/425 unrelated کی اصل membership manifest نہ ہونے کی وجہ سے باقی +18 کو ان زمروں میں قطعی classify نہیں کیا گیا۔
- `tools/RUN-TESTS.cmd` میں آخری معلوم `EXPECTED=4729` تھا؛ موجودہ source scan 4761 ہے۔ اس count mismatch کو test result یا چھپا ہوا pass نہ کہیں۔

## 12. ZIP، downloadable file اور package کی حد

`area11a-workspace-fixed.zip` سابقہ مرحلے میں 1,324 files / 41,315,181 bytes کے ساتھ بنایا گیا تھا۔ وہ source snapshot ہے، `.git` یا Git history نہیں۔ وہ اس handover سے پہلے بنی تھی، اس لیے اس میں `HANDOVER-COMPLETE-URDU.md` شامل نہیں۔ `area11a-workspace-full.zip` اس سے پرانی ہے اور source-level fixes سے پہلے کی snapshot ہے۔

اس فائل کو صارف نے الگ handover کے طور پر مانگا ہے؛ یہ خود project source یا tested release نہیں۔ نیا ZIP/release package بنانے کا فیصلہ الگ صارف اجازت سے ہو، اور package کے نام/مواد/Windows verification واضح لکھے جائیں۔

## 13. اگلے محفوظ مراحل

1. **پہلے scope/فہرست:** 14 mixed اور 425 unrelated paths کی اصل manifest نہ ملنے تک کوئی فائل اس کے نام سے منتخب نہ کریں۔ Current status کی collapsed-directory گنتی کو lost files نہ کہیں۔
2. **Supervisor separation:** چار dedicated نئی files کو source review کریں؛ پانچ shared files پر صرف ضرورت کے hunks؛ `PermissionService.cs` اور `PermissionDocumentation.cs` live remote سے برابر ہیں، لہٰذا انہیں local changes نہ لکھیں۔ Missing `Modules.*` keys کے لیے پہلے صارف سے فیصلہ لیں۔
3. **Mixed Settings:** `SettingsView.xaml` کے Supervisor permission اور credit-limit حصے الگ review/staging scopes ہیں۔
4. **Build blockers:** `PurchaseService` scope conflict، missing `PendingOnlineRefunds`, `AppServices.SafeCash`, provisional operation constant اور supervisor module constants کی فہرست صارف کو دکھائیں؛ permission/business policy خود سے نہ بدلیں۔
5. **Windows verification:** مناسب Windows PC پر restore/build، `tools\RUN-TESTS.cmd`، actual count reconciliation، پھر UI/physical acceptance۔ Test fail ہو تو روکیں؛ auto-fix نہیں۔
6. **Package:** صرف scope، build status، test count اور شامل files واضح ہونے کے بعد تازہ package؛ کوئی ZIP خود سے commit نہ ہو۔

## 14. تاریخی provenance اور آخری نوٹ

- اس دستاویز میں workspace/source، existing docs اور اس سیشن کے سابقہ read-only results کو ایک جگہ جمع کیا گیا ہے؛ ہر تاریخی CI/run اپنے اپنے commit کا حوالہ ہے، current dirty workspace کا نہیں۔
- `HANDOFF.md` اور موجودہ دوسری handoff/progress files الگ موجود ہیں؛ یہ file انہیں overwrite کرنے کے لیے نہیں۔
- اس handover کا مقصد نئی AI کو project context، done/pending، معنی، اہم paths، errors اور unknowns دینا ہے—کسی missing 14/425 manifest، absent backup ref، یا Windows test result کو ایجاد کرنا نہیں۔
- آخری معلوم code `HEAD` سابقہ check کے مطابق `a9145490af02631d1d296124ea6aad1f377f4dea` تھا؛ اس handover کے لیے کوئی commit نہیں بنایا گیا۔
- اس فائل کی تخلیق سے پہلے Git commands نہیں چلائے گئے؛ branch/remote values **پچھلے check کی تاریخ کے مطابق** ہیں۔
