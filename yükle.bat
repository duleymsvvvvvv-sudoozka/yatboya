@echo off
REM Bu BAT dosyasi, Laravel projenizi GitHub'a otomatik yukler.
REM ONEMLI: Bu dosyayi proje klasorunuzun icine (cms klasorune) atin ve calistirin.
REM Once .gitignore dosyasini duzeltir (tum # isaretlerini siler, standart Laravel yapar).
REM Sonra git add, commit, push yapar. Remote zaten varsa kullanir, yoksa ekler.
REM Uyari: --force ile push eder, remote'daki her seyi ezer (yeni repo icin guvenli).
echo ================================
echo Laravel Proje GitHub Yukleme Script'i
echo ================================
echo Proje klasoru: %cd%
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
REM 2. Git status kontrolu (opsiyonel, bilgi icin)
git status
REM 3. Remote kontrol et ve ekle/ayarlayin
git remote -v | findstr "origin" >nul
if errorlevel 1 (
echo Remote origin ekleniyor...
git remote add origin https://github.com/duleymsvvvvvv-sudoozka/yatboya.git
) else (
echo Remote origin zaten var, URL dogrulanacak...
git remote set-url origin https://github.com/duleymsvvvvvv-sudoozka/yatboya.git
)
echo Remote: %git remote -v%
REM 4. Degisiklikleri ekle
echo Dosyalari ekliyorum...
git add .
REM 5. Commit yap
echo Commit yapiyorum...
git commit -m "Otomatik yukleme: Desix CMS Laravel projesi (Tarih: %date% %time%)"
if errorlevel 1 (
echo Commit hatasi! Muhtemelen hic degisiklik yok veya hata var.
pause
exit /b 1
)
REM 6. Ana dali main yap
git branch -M main
REM 7. Push et (force ile, yeni repo icin)
echo Push ediliyor (force)...
git push -u origin main --force
if errorlevel 1 (
echo Push hatasi! Asagidaki adimlari dene:
echo 1. git pull origin main --allow-unrelated-histories
echo 2. git push -u origin main
echo Hata mesaji:
git push -u origin main --force 2^>^&1
pause
exit /b 1
)
echo ================================
echo BASARILI! Projeniz yuklendi.
echo GitHub: https://github.com/duleymsvvvvvv-sudoozka/yatboya
echo Kontrol edin ve gerekirse .env.example'i guncelleyin.
echo ================================
pause