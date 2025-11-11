@echo off
REM Bu BAT dosyasi, Laravel projenizi GitHub'a otomatik yukler (Yeni adres: yatboyacisicom.git).
REM ONEMLI: Bu dosyayi proje klasorunuzun icine (cms klasorune) atin ve calistirin.
REM Once .gitignore dosyasini duzeltir.
REM Sonra durum kontrolu yapar: Eger zaten sync ise, basarili der.
REM Commit hatasi alirsa atlar, push yapar.
REM Uyari: --force ile push eder, ama sync kontroluyle gereksiz yapmaz.

echo ================================
echo Laravel Proje GitHub Yukleme Script'i (Final - Sync Kontrolu)
echo ================================
echo Proje klasoru: %cd%
echo Yeni GitHub: https://github.com/yatboyacisi/yatboyacisicom.git
echo Tarih: %date% %time%
echo ================================

REM 1. .gitignore dosyasini duzelt (yeni bir tane olustur, standart Laravel)
echo Duzeltiyorum .gitignore dosyasini...
(
echo # Laravel
echo /node_modules
echo /public/hot
echo /public/storage
echo /storage/*.key
echo /vendor
echo .env
echo .env.backup
echo .env.production
echo Homestead.json
echo Homestead.yaml
echo npm-debug.log
echo yarn-error.log
echo .phpunit.result.cache
echo /.phpunit.cache
echo /.fleet
echo /.idea
echo /.vscode
echo .DS_Store
echo Thumbs.db
) > .gitignore
echo .gitignore duzeltildi!

REM 2. Git init yap (eger yoksa)
git rev-parse --git-dir >nul 2>&1
if errorlevel 1 (
    echo Git reposu baslatiliyor...
    git init
)

REM 3. Git status kontrolu (bilgi icin)
echo Mevcut durum:
git status

REM 4. Remote kontrol et ve ekle/ayarlayin (YENI ADRES)
git remote -v | findstr "origin" >nul
if errorlevel 1 (
    echo Remote origin ekleniyor...
    git remote add origin https://github.com/yatboyacisi/yatboyacisicom.git
) else (
    echo Remote origin zaten var, URL guncelleniyor...
    git remote set-url origin https://github.com/yatboyacisi/yatboyacisicom.git
)
echo Remote ayarlandi: 
git remote -v

REM 5. Degisiklikleri ekle (gitignore'a gore)
echo Dosyalari ekliyorum...
git add .

REM 6. Sync kontrolu yap: Eger up-to-date ise, basarili de ve bitir
echo Sync kontrolu yapiliyor...
git status | findstr "up to date" >nul
if not errorlevel 1 (
    echo Zaten senkronize! Push gereksiz.
    echo ================================
    echo BASARILI! Projeniz yuklendi (zaten var).
    echo GitHub: https://github.com/yatboyacisi/yatboyacisicom
    echo Tarayicida kontrol et.
    echo ================================
    pause
    exit /b 0
)

REM 7. Commit yap (eğer değişiklik varsa)
echo Commit deneniyor...
git commit -m "Otomatik yukleme: Desix CMS Laravel projesi (Tarih: %date% %time%)" 2>nul
if errorlevel 1 (
    echo Commit atlandi: Hic degisiklik yok.
)

REM 8. Ana dali main yap (eger gerekirse)
git branch -M main 2>nul

REM 9. Push et (force ile)
echo Push ediliyor (force)...
git push -u origin main --force
if errorlevel 1 (
    echo Push hatasi! Manuel dene:
    echo git pull origin main --allow-unrelated-histories
    echo Sonra git push -u origin main
    echo Hata detayi:
    git push -u origin main 2^>^&1
    pause
    exit /b 1
)

echo ================================
echo BASARILI! Projeniz yuklendi.
echo GitHub: https://github.com/yatboyacisi/yatboyacisicom
echo ================================
pause