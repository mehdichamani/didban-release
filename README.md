# 🛡️ دیدبان (Didban) - بسته نصبی و خروجی‌های رسمی

سامانه هوشمند و یکپارچه پایش، نظارت و گزارش‌گیری تجهیزات نظارت تصویری Hikvision.  
این مخزن میزبان بسته‌های اجرایی مستقل کامپایل‌شده (Standalone)، اسکریپت‌های نصب هوشمند و انتشارهای رسمی نرم‌افزار دیدبان است.

---

## ⚡ ۱. نصب سریع و هوشمند با یک دستور (توصیه‌شده)

برای نصب خودکار بسته مستقل (بدون نیاز به نصب پایتون، کامپایلر یا هیچ پیش‌نیازی)، کافی است دستور زیر را در ترمینال سیستم‌عامل خود اجرا نمایید:

### 🐧 در لینوکس (Ubuntu, Debian, RHEL, CentOS, Arch):
ترمینال را باز کرده و دستور زیر را اجرا کنید:

```bash
curl -fsSL https://raw.githubusercontent.com/mehdichamani/didban-release/main/install.sh | bash
```

> **ویژگی‌های اسکریپت نصب لینوکس:**
> - دانلود خودکار آخرین نسخه پایدار از مخزن ریلیز
> - استخراج در مسیر دلخواه (پیش‌فرض: `/opt/didban` یا `~/didban`)
> - ساخت پوشه `data/`
> - دریافت تعاملی نام کاربری و رمز عبور مدیر و تولید هش امن رمز توسط موتور برنامه
> - پیکربندی خودکار فایل `.env`
> - راه‌اندازی و فعال‌سازی سرویس پس‌زمینه خودکار لینوکس (`systemd`)
> - قابلیت تشخیص نصب قبلی و به‌روزرسانی (Update) سریع بدون آسیب به تنظیمات و داده‌ها

---

### 🪟 در ویندوز (Windows 10, 11, Windows Server):
ساده‌ترین و سریع‌ترین روش، دانلود و اجرای فایل نصاب کم‌حجم **`didban-setup-windows-x86_64.exe`** از صفحه **[Releases](https://github.com/mehdichamani/didban-release/releases/latest)** یا اجرای دستور زیر در **PowerShell (Admin)** است:

```powershell
irm https://raw.githubusercontent.com/mehdichamani/didban-release/main/install.ps1 | iex
```

> **ویژگی‌های نصب‌کننده ویندوز:**
> - حجم بسیار کم (~۲ مگابایت) و دریافت خودکار آخرین نسخه هسته ویندوز از رلیز رسمی (با پشتیبانی از آینه کمکی و راستی‌آزمایی `SHA256`)
> - امکان انتخاب ماژول‌های جانبی در ویزارد: **پخش زنده (`go2rtc`)** و **موتور گویش فارسی (`tiny-ava v2`)**
> - دریافت تنظیمات اتصال شعبه (`HUB_URL`، `BRANCH_CODE`، `BRANCH_SECRET_TOKEN`) و ساخت خودکار فایل `.env` در نصب اول
> - ثبت و اجرای خودکار تسک زمان‌بندی‌شده **`DidbanNode` (Scheduled Task)** در Startup با دسترسی `SYSTEM` و باز کردن پورت فایروال
> - پشتیبانی از به‌روزرسانی مستقیم به نسخه‌های جدید با حفظ کامل پایگاه‌داده (`data/`)، لاگ‌ها و تنظیمات `.env`
> - پشتیبانی از **نصب کاملاً آفلاین** با قرار دادن فایل‌های رلیز در پوشه `packages\` کنار فایل نصاب

---

## 🔄 ۲. نحوه به‌روزرسانی سامانه به نسخه جدید (Update)

هر زمان نسخه جدیدی از دیدبان منتشر شود، بدون نگرانی از دست رفتن اطلاعات یا تنظیمات، کافی است:

- **در لینوکس:** دستور نصب را مجدداً اجرا فرمایید تا گزینه Update فعال شده و نسخه جدید جایگزین گردد:
  ```bash
  curl -fsSL https://raw.githubusercontent.com/mehdichamani/didban-release/main/install.sh | bash
  ```
- **در ویندوز:** فایل `didban-setup-windows-x86_64.exe` را مجدداً اجرا کنید یا دستور زیر را در PowerShell بزنید (اطلاعات `data/` و `.env` دست‌نخورده باقی می‌مانند):
  ```powershell
  irm https://raw.githubusercontent.com/mehdichamani/didban-release/main/install.ps1 | iex
  ```

---

## 📦 ۳. نصب دستی و آفلاین (محیط‌های ایزوله بدون اینترنت)

در صورتی که سرور شما به اینترنت دسترسی مستقیم ندارد:
1. فایل‌های مورد نیاز را از بخش **[Releases](https://github.com/mehdichamani/didban-release/releases)** روی یک سیستم دیگر دانلود نمایید:
   - لینوکس: `didban-linux-x86_64.tar.gz`
   - ویندوز (پیشنهادی): فایل نصاب `didban-setup-windows-x86_64.exe` به همراه پوشه‌ای به نام `packages` کنار آن شامل `manifest.json`، بسته هسته (`didban-branch-windows-x86_64.zip`) و در صورت نیاز بسته‌های جانبی (`didban-addon-go2rtc-windows-x86_64.zip` و `didban-addon-tts-tiny-ava-v2.zip`).
2. فایل نصاب را به همراه پوشه `packages` به سرور منتقل کرده و `didban-setup-windows-x86_64.exe` را اجرا کنید؛ نصاب به‌طور خودکار بسته‌ها را از پوشه محلی می‌خواند.

---

## 🛠️ دستورات مدیریت سرویس پس از نصب

### در لینوکس:
```bash
sudo systemctl status didban    # مشاهده وضعیت سرویس
sudo systemctl restart didban   # راه‌اندازی مجدد
sudo systemctl stop didban      # توقف موقت سرویس
journalctl -u didban -f         # مشاهده لاگ‌های زنده
```

### در ویندوز (PowerShell با دسترسی Administrator):
```powershell
Get-ScheduledTask -TaskName "DidbanNode"    # بررسی وضعیت سرویس
Start-ScheduledTask -TaskName "DidbanNode"  # اجرای سرویس
Stop-ScheduledTask -TaskName "DidbanNode"   # توقف موقت سرویس
```

---

*تمامی بسته‌ها و خروجی‌های این مخزن به صورت خودکار توسط پایپلاین رسمی GitHub Actions کامپایل و منتشر می‌شوند.*
