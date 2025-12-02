@echo off
REM DevOps Projesi Başlatma Scripti (Windows)

echo 🚀 DevOps Training Projesi Başlatılıyor...

echo 1. Python kontrol ediliyor...
python --version >nul 2>&1
if errorlevel 1 (
    echo Python bulunamadı. Lütfen Python yükleyin.
    pause
    exit /b 1
)

echo 2. Dependencies yükleniyor...
pip install -r requirements.txt

echo 3. Docker kontrol ediliyor...
docker --version >nul 2>&1
if errorlevel 1 (
    echo Docker bulunamadı. Sadece Python uygulaması başlatılıyor...
    python app.py
) else (
    echo Docker bulundu!
    set /p choice="Docker Compose ile tüm stack'i başlatmak ister misiniz? (y/n): "
    if /i "%choice%"=="y" (
        echo Docker Compose başlatılıyor...
        docker-compose up -d
        echo ✅ Tüm servisler başlatıldı!
        echo Web App: http://localhost:5000
        echo Prometheus: http://localhost:9090
        echo Grafana: http://localhost:3000 (admin/admin123)
    ) else (
        echo Sadece Python uygulaması başlatılıyor...
        python app.py
    )
)

echo ✅ Proje başlatıldı!
pause

