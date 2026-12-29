# =============================================
# سكريبت تنظيف اللغات - يسيب الإنجليزي الأمريكي فقط
# يعمل على ويندوز 10 و 11
# =============================================

Write-Host "جاري تنظيف كل اللغات وترك en-US فقط..." -ForegroundColor Yellow

# إنشاء قائمة جديدة تحتوي على الإنجليزي الأمريكي فقط
$NewList = New-WinUserLanguageList "en-US"

# تطبيق القائمة الجديدة بقوة
Set-WinUserLanguageList $NewList -Force

Write-Host "تم تطبيق اللغة الإنجليزية الأمريكية فقط بنجاح!" -ForegroundColor Green
Write-Host "سيتم إعادة تشغيل الكمبيوتر تلقائيًا بعد 5 ثواني..." -ForegroundColor Cyan

# انتظار 5 ثواني
Start-Sleep -Seconds 5

# إعادة تشغيل الكمبيوتر
Restart-Computer -Force