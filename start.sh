#!/bin/bash
# DevOps Projesi Başlatma Scripti

echo "🚀 DevOps Training Projesi Başlatılıyor..."

# Renkler
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}1. Python dependencies kontrol ediliyor...${NC}"
if ! command -v python3 &> /dev/null; then
    echo "Python3 bulunamadı. Lütfen Python3 yükleyin."
    exit 1
fi

echo -e "${BLUE}2. Dependencies yükleniyor...${NC}"
pip3 install -r requirements.txt

echo -e "${BLUE}3. Docker kontrol ediliyor...${NC}"
if command -v docker &> /dev/null; then
    echo -e "${GREEN}Docker bulundu!${NC}"
    
    read -p "Docker Compose ile tüm stack'i başlatmak ister misiniz? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo -e "${BLUE}Docker Compose başlatılıyor...${NC}"
        docker-compose up -d
        echo -e "${GREEN}✅ Tüm servisler başlatıldı!${NC}"
        echo -e "${GREEN}Web App: http://localhost:5000${NC}"
        echo -e "${GREEN}Prometheus: http://localhost:9090${NC}"
        echo -e "${GREEN}Grafana: http://localhost:3000 (admin/admin123)${NC}"
    else
        echo -e "${BLUE}Sadece Python uygulaması başlatılıyor...${NC}"
        python3 app.py
    fi
else
    echo -e "${BLUE}Docker bulunamadı. Sadece Python uygulaması başlatılıyor...${NC}"
    python3 app.py
fi

echo -e "${GREEN}✅ Proje başlatıldı!${NC}"

