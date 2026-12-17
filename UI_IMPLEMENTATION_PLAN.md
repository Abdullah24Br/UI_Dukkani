# Dukkani (دكّاني) — UI Architecture & Implementation Plan

> **Architecture**: Feature-First Clean Architecture (UI-First)  
> **Directionality**: RTL (`TextDirection.rtl`) — Arabic (`ar`) primary locale (`flutter_localizations`)  
> **Theme Support**: Light Mode (Warm Cream `#F7F6F2`) & Dark Mode (Matte Black `#111111`) with Gold Brand Accent (`#FCD24F`)  
> **Navigation**: `go_router` with `StatefulShellRoute.indexedStack` for the 5-tab floating pill bottom navigation bar  
> **Design Viewport Baseline**: `390 × 891` logical pixels (mobile portrait)

---

## 1. Visual Design System Summary

### 1.1 Color Palette (Exact Values Sampled from Mockups & Brand SVGs)

| Token | Light Mode | Dark Mode | Usage |
|---|---|---|---|
| `scaffoldBackground` | `#F7F6F2` | `#111111` | App canvas / page background |
| `surface` | `#FFFFFF` | `#1D1D1D` | Cards, bottom sheets, search bars, floating nav bar |
| `surfaceSubtle` | `#EAE8E2` | `#262626` | Nested icon tiles, segmented track, secondary containers |
| `surfaceElevated` | `#E8E3D8` | `#303030` | Warm sand pills, borders, dividers, inactive toggles |
| `primary` | `#FCD24F` | `#FCD24F` | Brand gold: hero cards, primary CTAs, active nav pill |
| `primarySoft` | `#FBF1CF` | `#30281A` | Soft gold icon containers & warning/partial badges |
| `onPrimary` | `#292C30` | `#292C30` | Text/icons placed on `#FCD24F` |
| `textPrimary` | `#292C30` | `#F5F5F5` | Headings, primary titles, numeric amounts |
| `textSecondary` | `#858580` | `#8E8E8E` | Subtitles, metadata, timestamps, hints |
| `textMuted` | `#909191` | `#797979` | Helper notes, disabled states, version labels |
| `border` | `#E8E3D8` | `#2E2E2E` | Subtle hairline borders on cards/inputs/sheets |
| `successBg` | `#E5EFE5` | `#192D21` | Paid (`مدفوع`) / Exchange (`استبدال`) / Remaining debt summary |
| `successText` | `#39734D` | `#A0DBB5` | Success badge & positive payment text |
| `warningBg` | `#FBF1CF` | `#30281A` | Partial (`جزئي`) / Pending (`معلّقة`) / Independent return |
| `warningText` | `#93701C` | `#F2D28B` | Warning badge & notice text |
| `dangerBg` | `#F8E7E5` | `#352323` | Debt (`دين` / `آجل`) / Archive & cancel actions |
| `dangerText` | `#A94D49` | `#F5B0AE` | Debt badge & destructive label text |
| `dangerStrong` | `#9E2A2B` | `#F5B0AE` | Destructive confirmation icon & CTA text |
| `notificationDot` | `#FF0004` | `#FF0004` | Unread notification indicator dot |

### 1.2 Typography Scale (Cairo Arabic Font Family)
- **Display / Page Title**: `26sp`, `FontWeight.w800`, height `1.2` (`الرئيسية`, `الفواتير`, `الديون`, `المزيد`)
- **Metric Hero**: `28sp`, `FontWeight.w800`, `tabularFigures` (`24,850`, `8,400`, `152.50`)
- **Headline / Sheet Title**: `20sp`, `FontWeight.w700` (`سعر الصرف`, `تفاصيل المدين`, `تأكيد إلغاء العملية`)
- **Section Title**: `18sp`, `FontWeight.w700` (`آخر الفواتير`, `المديونون`, `إدارة المحل`)
- **Card Title / Button Primary**: `15sp`, `FontWeight.w700` (`بيع مباشر`, `حفظ المدين`)
- **Body Medium**: `14sp`, `FontWeight.w500` (list titles, filter chips, segmented tabs)
- **Body Small / Subtitle**: `12sp`, `FontWeight.w400` (`#1042 · 10:45 ص`, helper hints)
- **Badge / Caption**: `11sp`, `FontWeight.w600` (`مدفوع`, `جزئي`, `دين`, `PDF · A4`)

### 1.3 Radii, Elevation & Spacing
- **Page Horizontal Padding**: `16dp` (`AppSpacing.md`)
- **Section Vertical Gap**: `20dp` (`AppSpacing.lg`)
- **Card Internal Padding**: `16dp` (compact list items: `12dp–14dp`)
- **Border Radii**:
  - Hero cards & Floating Bottom Nav: `24dp`
  - Bottom Sheets (top corners): `28dp`
  - Standard Cards, Inputs, Primary CTA Buttons: `16dp`
  - Icon Square Containers (`44×44` / `40×40`): `12dp`–`14dp`
  - Pills, Segmented Controls, Status Badges: `999dp` (full capsule) or `10dp`–`12dp`
- **Elevation / Shadows**: Minimal flat-layered UI using subtle `1dp` borders (`#E8E3D8` / `#2E2E2E`) and a single soft ambient shadow on the floating bottom navigation bar (`blurRadius: 20`, `offset: (0, 6)`, `opacity: 0.08` light / `0.35` dark).

---

## 2. Folder Structure (`lib/`)

```text
lib/
├── main.dart
├── core/
│   ├── router/
│   │   ├── app_routes.dart          # Named route constants & paths
│   │   └── app_router.dart          # GoRouter with StatefulShellRoute + stub routes
│   ├── theme/
│   │   ├── app_colors.dart          # Light/Dark ColorScheme + DukkaniColors ThemeExtension
│   │   ├── app_spacing.dart         # Standard spacing, radii, shadows, sizes
│   │   ├── app_typography.dart      # Cairo Arabic typography scale & tabular numerals
│   │   └── app_theme.dart           # ThemeData.light & ThemeData.dark
│   └── widgets/                     # Shared reusable UI components (to be built with batches)
└── features/
    ├── home/presentation/           # screens/ & widgets/
    ├── products/presentation/       # screens/ & widgets/ (stub tab for nav consistency)
    ├── invoices/presentation/       # screens/ & widgets/ (Sales, Purchases, Returns)
    ├── debts/presentation/          # screens/ & widgets/ (Debtors, Details, Statement)
    ├── more/presentation/           # screens/ & widgets/ (More Hub, Exchange Rate, Store Info)
    └── subscription/presentation/   # widgets/ (Trial Expired sheet)
```

---

## 3. Complete Screen & Mockup Mapping

> Note: Design mockup folders are located in the workspace root (`01.01 _ الرئيسية/`, `03.01 _ المبيعات والفواتير/`, etc., plus `90.* _ واجهات بحاجة للتصنيف/`).

### 3.1 Main Navigation Tabs (`StatefulShellRoute`)

| Ref Image | Screen Name | Route Path | Notes & Dark Variant |
|---|---|---|---|
| `01.01 _ الرئيسية/V2.png` | **HomeScreen** (`الرئيسية`) | `/` | Primary v2 Home. Dark ref: `90.117 _ واجهات بحاجة للتصنيف/Dark.png`. Legacy v1 ref (superseded): `90.123 _ واجهات بحاجة للتصنيف/الرئيسية.png` |
| *(No mockup yet — Stub)* | **ProductsScreen** (`المنتجات`) | `/products` | Tab #2 (Cube icon) in floating bottom nav; stub placeholder for Batch alignment |
| `03.01 _ المبيعات والفواتير/المبيعات.png` | **InvoicesHubScreen — Sales Tab** (`الفواتير - المبيعات`) | `/invoices` | Segmented tab 0 (`المبيعات`). Dark ref: `90.119 _ واجهات بحاجة للتصنيف/Dark.png` |
| `05.01 _ المشتريات/المشتريـات.png` | **InvoicesHubScreen — Purchases Tab** (`الفواتير - المشتريات`) | `/invoices?tab=purchases` | Segmented tab 1 (`المشتريات`); uses `آجل` status badge & `+ شراء جديد` CTA |
| `06.01 _ المرتجعات/المرتجعات.png` | **InvoicesHubScreen — Returns Tab** (`الفواتير - المرتجعات`) | `/invoices?tab=returns` | Segmented tab 2 (`المرتجعات`); uses return type badges (`مرتجع بيع`, `مرتجع شراء`, `استبدال`, `مرتجع مستقل`) |
| `07.01 _ الديون/الديون.png` | **DebtsScreen** (`الديون`) | `/debts` | Debtors overview & list. Dark ref: `90.120 _ واجهات بحاجة للتصنيف/Dark.png` |
| `09.03 _ الإعدادات والمزيد/المزيد.png` | **MoreScreen** (`المزيد`) | `/more` | Store management & app settings hub. Dark ref: `90.121 _ واجهات بحاجة للتصنيف/Dark.png` |

### 3.2 Sub-Screens (Pushed Full-Screen Routes)

| Ref Image | Screen Name | Route Path | Parent Trigger |
|---|---|---|---|
| `90.110 _ واجهات بحاجة للتصنيف/إضافة مدين.png` | **AddDebtorScreen** (`إضافة مدين`) | `/debts/add` | Tap `+ إضافة مدين` CTA on `DebtsScreen` |
| `90.111 _ واجهات بحاجة للتصنيف/تفاصيل المدين.png` | **DebtorDetailsScreen** (`تفاصيل المدين`) | `/debts/:debtorId` | Tap any debtor row in `DebtsScreen` |
| `90.112 _ واجهات بحاجة للتصنيف/تعديل المدين.png` | **EditDebtorScreen** (`تعديل المدين`) | `/debts/:debtorId/edit` | Tap `تعديل بيانات المدين` in `DebtorOptionsSheet` |
| `90.114 _ واجهات بحاجة للتصنيف/كشف الحساب.png` | **AccountStatementScreen** (`كشف الحساب`) | `/debts/:debtorId/statement` | Tap `كشف الحساب` quick action on `DebtorDetailsScreen` or in `DebtorOptionsSheet` |

### 3.3 Modal Bottom Sheets & Overlays (No Dedicated Route; Triggered via `showModalBottomSheet`)

| Ref Image (+ Standalone Component Ref) | Sheet / Widget Name | Triggered From |
|---|---|---|
| `03.02`, `05.02`, `06.02` (`90.71`, `90.75`, `90.80`) | **DateRangeFilterSheet** (`الفترة الزمنية`) | Tap date pill (`اليوم` / calendar) on Sales, Purchases, or Returns tab |
| `03.03`, `05.03` (`90.72`, `90.76`) | **PaymentStatusFilterSheet** (`حالة الدفع`) | Tap status filter pill (`كل الحالات`) on Sales (`مدفوع/جزئي/دين`) or Purchases (`مدفوع/جزئي/آجل`) |
| `06.03` (`90.81`) | **ReturnTypeFilterSheet** (`نوع المرتجع`) | Tap type filter pill (`كل الأنواع`) on Returns tab |
| `07.02` (`90.86`) | **RecordDebtSheet** (`تسجيل دين`) | Tap `تسجيل دين` on `DebtsScreen` or `DebtorDetailsScreen` |
| `07.03` (`90.85`) | **RecordPaymentSheet** (`تسجيل تسديد`) | Tap `تسجيل تسديد` on `DebtsScreen` or `DebtorDetailsScreen` |
| `07.04` (`90.87`) | **DebtForgivenessSheet** (`إعفاء من الدين`) | Tap `إعفاء من الدين` quick action on `DebtorDetailsScreen` |
| `90.113` (`90.84`) | **DebtorOptionsSheet** (`خيارات المدين`) | Tap `...` top-left button on `DebtorDetailsScreen` |
| `09.01`, `09.02` | **ExchangeRateSheet** (`سعر الصرف` — `تلقائي` / `يدوي`) | Tap USD rate card (`سعر الدولار الآن`) on `HomeScreen` |
| `90.33 _ واجهات بحاجة للتصنيف/تأكيد إلغاء العملية.png` | **ConfirmCancelSheet** (`تأكيد إلغاء العملية`) | Destructive cancel action on an invoice/operation |
| `90.38 _ واجهات بحاجة للتصنيف/انتهت الفترة التجريبية.png` | **TrialExpiredSheet** (`انتهت الفترة التجريبية`) | Triggered when trial expires upon attempting a write operation |

---

## 4. Navigation Links Matrix

| Source Screen | Action / Control | Destination |
|---|---|---|
| **Floating Bottom Nav** (Global across 5 root tabs) | Tap Home / Products / Invoices / Debts / More icon | Switch `StatefulNavigationShell` branch (`/`, `/products`, `/invoices`, `/debts`, `/more`) |
| **HomeScreen** (`/`) | Tap `سعر الدولار الآن` card | Open `ExchangeRateSheet` (`09.01` / `09.02`) |
| **HomeScreen** (`/`) | Tap `مسح الباركود` or `فاتورة يدوية` | Future POS / New Sale flow (stubbed action / snackbar until POS mockups arrive) |
| **HomeScreen** (`/`) | Tap `عرض الكل <` next to `آخر الفواتير` | Navigate to `/invoices` (Sales tab) |
| **HomeScreen** (`/`) | Tap an invoice row | Navigate to `/invoices` or invoice detail action (`ConfirmCancelSheet` `90.33` demo hook) |
| **InvoicesHubScreen** (`/invoices`) | Tap `المبيعات` / `المشتريات` / `المرتجعات` segment | Switch active invoice mode inside `InvoicesHubScreen` |
| **InvoicesHubScreen** (`/invoices`) | Tap date pill (`اليوم`) | Open `DateRangeFilterSheet` (`03.02` / `05.02` / `06.02`) |
| **InvoicesHubScreen** (`/invoices`) | Tap status/type pill (`كل الحالات` / `كل الأنواع`) | Open `PaymentStatusFilterSheet` (`03.03`/`05.03`) or `ReturnTypeFilterSheet` (`06.03`) |
| **DebtsScreen** (`/debts`) | Tap `+ إضافة مدين` | Push `/debts/add` (`AddDebtorScreen`) |
| **DebtsScreen** (`/debts`) | Tap `تسجيل تسديد` / `تسجيل دين` | Open `RecordPaymentSheet` / `RecordDebtSheet` |
| **DebtsScreen** (`/debts`) | Tap any debtor card | Push `/debts/:debtorId` (`DebtorDetailsScreen`) |
| **DebtorDetailsScreen** (`/debts/:id`) | Tap `تسجيل تسديد` / `تسجيل دين` / `إعفاء من الدين` | Open `RecordPaymentSheet` / `RecordDebtSheet` / `DebtForgivenessSheet` |
| **DebtorDetailsScreen** (`/debts/:id`) | Tap `كشف الحساب` | Push `/debts/:debtorId/statement` (`AccountStatementScreen`) |
| **DebtorDetailsScreen** (`/debts/:id`) | Tap `...` top-left menu | Open `DebtorOptionsSheet` (`90.113`) |
| **DebtorOptionsSheet** | Tap `تعديل بيانات المدين` | Push `/debts/:debtorId/edit` (`EditDebtorScreen`) |
| **DebtorOptionsSheet** | Tap `كشف الحساب` | Push `/debts/:debtorId/statement` (`AccountStatementScreen`) |
| **MoreScreen** (`/more`) | Tap theme toggle or Settings (`الإعدادات`) | Toggle Light/Dark `ThemeMode` / future sub-screens |

---

## 5. Shared Reusable Widgets (`lib/core/widgets/`)

1. **`DukkaniFloatingNavBar`**: Floating white/dark pill bottom navigation bar with 5 icons and active gold circular pill (`#FCD24F`).
2. **`DukkaniHeroCard`**: Gold (`#FCD24F`) rounded-24 container supporting Home welcome/scanner banner, Debts summary banner, Debtor balance banner, and Store banner.
3. **`DukkaniSearchBar`**: Pill-shaped search input (`#FFFFFF` / `#1D1D1D`) with leading/trailing search & barcode/filter icon buttons.
4. **`DukkaniSegmentedControl`**: Pill-track (`#EAE8E2` / `#262626`) segmented toggle with animated white/dark active capsule (`المبيعات/المشتريات/المرتجعات`, `تلقائي/يدوي`, `تسديد جزئي/تسديد كامل`, etc.).
5. **`DukkaniStatusBadge`**: Semantic pill badge (`مدفوع`, `جزئي`, `دين`, `آجل`, `استبدال`, `مرتجع بيع`, `مرتجع مستقل`) driven by `DukkaniColors` theme extension.
6. **`DukkaniTransactionTile`**: Standardized RTL card row with rounded square icon container (`44×44`), title + metadata (`#1042 · 10:45 ص`), currency amount (`ل.س`), and optional status badge/running balance.
7. **`DukkaniBottomSheetScaffold`**: Standardized modal bottom sheet shell with drag handle, close (`×`) button, title + optional icon header, and full-width gold/danger primary CTA button.
8. **`DukkaniPrimaryButton` & `DukkaniIconCircleButton`**: Rounded-16 full-width gold CTA (`#FCD24F`) and circular/squircle back (`→`), close (`×`), and more (`...`) header buttons.
9. **`DukkaniAmountField`**: Specialized RTL currency input field with `ل.س` unit badge/selector and tabular numeric formatting.

---

## 6. Milestone Batches (2–3 Connected Screens per Batch)

- **Batch 1 — Core Shell, Home & Exchange Rate** *(3 screens/overlays)*:
  - `DukkaniFloatingNavBar` shell + `HomeScreen` (`01.01` & Dark `90.117`) + `ExchangeRateSheet` (`09.01`, `09.02`) + `TrialExpiredSheet` (`90.38`).
- **Batch 2 — Invoices Hub & Filters** *(3 connected views + filter sheets)*:
  - `InvoicesHubScreen` covering Sales (`03.01` / Dark `90.119`), Purchases (`05.01`), and Returns (`06.01`) + `DateRangeFilterSheet`, `PaymentStatusFilterSheet`, `ReturnTypeFilterSheet`, and `ConfirmCancelSheet` (`90.33`).
- **Batch 3 — Debts Overview & Debtor CRUD** *(3 connected screens)*:
  - `DebtsScreen` (`07.01` / Dark `90.120`) + `AddDebtorScreen` (`90.110`) + `EditDebtorScreen` (`90.112`).
- **Batch 4 — Debtor Details, Operations & Statement** *(2 screens + 4 action sheets)*:
  - `DebtorDetailsScreen` (`90.111`) + `AccountStatementScreen` (`90.114`) + `RecordDebtSheet` (`07.02`), `RecordPaymentSheet` (`07.03`), `DebtForgivenessSheet` (`07.04`), `DebtorOptionsSheet` (`90.113`).
- **Batch 5 — More Hub, Theme Switching & Polish** *(1 screen + stub alignment)*:
  - `MoreScreen` (`09.03` / Dark `90.121`), interactive Light/Dark theme switcher, and `ProductsScreen` stub refinement.
