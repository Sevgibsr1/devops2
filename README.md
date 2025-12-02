# 🚀 DevOps Training Projesi

Bu proje, DevOps stajı için kapsamlı bir öğrenme projesidir. Tüm DevOps araçlarını ve best practice'leri içerir.

## 📚 Proje İçeriği

Bu proje şunları içerir:
- ✅ **Web Uygulaması** (Python Flask)
- ✅ **Docker** (Containerization)
- ✅ **Docker Compose** (Multi-container orchestration)
- ✅ **CI/CD Pipeline** (GitHub Actions)
- ✅ **Terraform** (Infrastructure as Code)
- ✅ **Kubernetes** (Container orchestration)
- ✅ **Monitoring** (Prometheus + Grafana)
- ✅ **Git** (Version Control)

## 🛠️ Kullanılan Teknolojiler

### 1. **Version Control - Git**
- **Neden?** Kod değişikliklerini takip etmek, işbirliği yapmak, versiyon yönetimi
- **Nasıl kullanılır?**
  ```bash
  git init
  git add .
  git commit -m "Initial commit"
  git remote add origin <your-repo-url>
  git push -u origin main
  ```

### 2. **Containerization - Docker**
- **Neden?** Uygulamayı her yerde aynı şekilde çalıştırmak, dependency sorunlarını çözmek
- **Nasıl kullanılır?**
  ```bash
  # Image build et
  docker build -t devops-app:latest .
  
  # Container çalıştır
  docker run -p 5000:5000 devops-app:latest
  ```

### 3. **Orchestration - Docker Compose**
- **Neden?** Birden fazla container'ı birlikte yönetmek (app + database + monitoring)
- **Nasıl kullanılır?**
  ```bash
  # Tüm servisleri başlat
  docker-compose up -d
  
  # Servisleri durdur
  docker-compose down
  ```

### 4. **CI/CD - GitHub Actions**
- **Neden?** Otomatik test, build ve deployment
- **Nasıl çalışır?** Her commit'te otomatik olarak:
  1. Testler çalışır
  2. Docker image build edilir
  3. Security scan yapılır
  4. Production'a deploy edilir (main branch'te)

### 5. **Infrastructure as Code - Terraform**
- **Neden?** Cloud infrastructure'ı kod olarak yönetmek, tekrar edilebilirlik
- **Nasıl kullanılır?**
  ```bash
  cd terraform
  terraform init
  terraform plan
  terraform apply
  ```

### 6. **Container Orchestration - Kubernetes**
- **Neden?** Production'da yüksek erişilebilirlik, otomatik scaling, self-healing
- **Nasıl kullanılır?**
  ```bash
  kubectl apply -f kubernetes/
  kubectl get pods
  kubectl get services
  ```

### 7. **Monitoring - Prometheus + Grafana**
- **Neden?** Uygulamanın sağlığını izlemek, performans metrikleri toplamak
- **Erişim:**
  - Prometheus: http://localhost:9090
  - Grafana: http://localhost:3000 (admin/admin123)

## 🚀 Hızlı Başlangıç

### Adım 1: Projeyi Klonlayın
```bash
git clone <your-repo-url>
cd devops2
```

### Adım 2: Python Dependencies Yükleyin
```bash
pip install -r requirements.txt
```

### Adım 3: Uygulamayı Çalıştırın (Development)
```bash
python app.py
```
Tarayıcıda http://localhost:5000 adresine gidin.

### Adım 4: Docker ile Çalıştırın
```bash
# Docker image build et
docker build -t devops-app:latest .

# Container çalıştır
docker run -p 5000:5000 devops-app:latest
```

### Adım 5: Docker Compose ile Tüm Stack'i Çalıştırın
```bash
docker-compose up -d
```

Bu komut şunları başlatır:
- Web uygulaması (port 5000)
- Prometheus (port 9090)
- Grafana (port 3000)

## 📖 DevOps Aşamaları

### 1. **Plan & Code**
- Kod yazma
- Git ile version control
- Code review

### 2. **Build**
- Docker image oluşturma
- Dependencies yükleme

### 3. **Test**
- Unit testler
- Integration testler
- Code quality kontrolü

### 4. **Release**
- Version tagging
- Artifact oluşturma

### 5. **Deploy**
- Infrastructure oluşturma (Terraform)
- Kubernetes'e deploy
- Blue-green veya canary deployment

### 6. **Operate**
- Monitoring (Prometheus)
- Logging
- Alerting

### 7. **Monitor**
- Performance metrikleri
- Error tracking
- User analytics

## 🎯 Öğrenme Yol Haritası

### Başlangıç Seviyesi
1. ✅ Git kullanımı
2. ✅ Docker temelleri
3. ✅ Docker Compose
4. ✅ CI/CD pipeline anlama

### Orta Seviye
1. ✅ Kubernetes temelleri
2. ✅ Terraform ile IaC
3. ✅ Monitoring ve logging
4. ✅ Security best practices

### İleri Seviye
1. ✅ Advanced Kubernetes (HPA, StatefulSets)
2. ✅ Multi-cloud deployment
3. ✅ Service mesh (Istio)
4. ✅ GitOps (ArgoCD)

## 📁 Proje Yapısı

```
devops2/
├── app.py                 # Ana web uygulaması
├── requirements.txt       # Python dependencies
├── Dockerfile            # Docker image tanımı
├── docker-compose.yml    # Multi-container setup
├── .github/
│   └── workflows/
│       └── ci-cd.yml     # CI/CD pipeline
├── terraform/
│   ├── main.tf          # Infrastructure tanımı
│   ├── variables.tf     # Variables
│   └── outputs.tf      # Outputs
├── kubernetes/
│   ├── deployment.yaml  # K8s deployment
│   ├── service.yaml     # K8s service
│   ├── ingress.yaml     # K8s ingress
│   └── hpa.yaml         # Auto-scaling
└── monitoring/
    ├── prometheus.yml   # Prometheus config
    └── grafana/         # Grafana configs
```

## 🔧 Komutlar

### Docker
```bash
# Build
docker build -t devops-app:latest .

# Run
docker run -p 5000:5000 devops-app:latest

# Logs
docker logs <container-id>

# Stop
docker stop <container-id>
```

### Docker Compose
```bash
# Start
docker-compose up -d

# Stop
docker-compose down

# Logs
docker-compose logs -f

# Rebuild
docker-compose up -d --build
```

### Kubernetes
```bash
# Deploy
kubectl apply -f kubernetes/

# Status
kubectl get pods
kubectl get services
kubectl get deployments

# Logs
kubectl logs <pod-name>

# Delete
kubectl delete -f kubernetes/
```

### Terraform
```bash
cd terraform

# Initialize
terraform init

# Plan (değişiklikleri göster)
terraform plan

# Apply (oluştur)
terraform apply

# Destroy (silmek)
terraform destroy
```

## 🌐 Endpoint'ler

- **Ana Sayfa:** http://localhost:5000
- **Health Check:** http://localhost:5000/health
- **API Info:** http://localhost:5000/api/info
- **Counter API:** http://localhost:5000/api/counter
- **Prometheus:** http://localhost:9090
- **Grafana:** http://localhost:3000

## 📝 Notlar

- Bu proje eğitim amaçlıdır
- Production için ek güvenlik önlemleri gerekir
- Cloud provider credentials gerekir (AWS, Azure, GCP)
- Kubernetes cluster gerekir (minikube, kind, veya cloud)

## 🤝 Katkıda Bulunma

1. Fork yapın
2. Feature branch oluşturun (`git checkout -b feature/amazing-feature`)
3. Commit yapın (`git commit -m 'Add amazing feature'`)
4. Push yapın (`git push origin feature/amazing-feature`)
5. Pull Request açın

## 📄 Lisans

Bu proje eğitim amaçlıdır.

## 🎓 Öğrenme Kaynakları

- [Docker Documentation](https://docs.docker.com/)
- [Kubernetes Documentation](https://kubernetes.io/docs/)
- [Terraform Documentation](https://www.terraform.io/docs)
- [GitHub Actions](https://docs.github.com/en/actions)
- [Prometheus Documentation](https://prometheus.io/docs/)

---

**İyi çalışmalar! 🚀**

