# 📚 DevOps Öğrenme Rehberi

Bu rehber, DevOps stajı için adım adım öğrenme yol haritasıdır.

## 🎯 DevOps Nedir?

DevOps, Development (Geliştirme) ve Operations (Operasyonlar) kelimelerinin birleşimidir. Yazılım geliştirme ve IT operasyonlarını birleştiren bir kültür ve uygulamalar setidir.

### DevOps'un Amacı:
- ✅ Daha hızlı deployment
- ✅ Daha az hata
- ✅ Daha iyi işbirliği
- ✅ Sürekli iyileştirme

## 📋 DevOps Aşamaları (CI/CD Pipeline)

### 1. **PLAN (Planlama)**
**Araçlar:** Jira, Trello, GitHub Issues
- Proje planlaması
- Requirement'ları belirleme
- Task'ları oluşturma

### 2. **CODE (Kod Yazma)**
**Araçlar:** VS Code, Git, GitHub/GitLab
- Kod yazma
- Version control
- Code review

### 3. **BUILD (Derleme)**
**Araçlar:** Docker, Maven, Gradle
- Kod derleme
- Dependencies yükleme
- Artifact oluşturma

### 4. **TEST (Test)**
**Araçlar:** Jest, pytest, Selenium
- Unit testler
- Integration testler
- E2E testler

### 5. **RELEASE (Yayınlama)**
**Araçlar:** GitHub Releases, Docker Hub
- Version tagging
- Artifact storage
- Release notes

### 6. **DEPLOY (Dağıtım)**
**Araçlar:** Kubernetes, Terraform, Ansible
- Infrastructure oluşturma
- Uygulama deployment
- Configuration management

### 7. **OPERATE (Çalıştırma)**
**Araçlar:** Kubernetes, Docker Swarm
- Container orchestration
- Service management
- Resource management

### 8. **MONITOR (İzleme)**
**Araçlar:** Prometheus, Grafana, ELK Stack
- Performance monitoring
- Error tracking
- Log aggregation

## 🛠️ DevOps Araçları ve Nedenleri

### Version Control
**Araç:** Git, GitHub, GitLab
**Neden?**
- Kod değişikliklerini takip etmek
- İşbirliği yapmak
- Rollback yapabilmek
- Branch stratejileri (GitFlow)

### Containerization
**Araç:** Docker
**Neden?**
- "Bende çalışıyordu" sorununu çözmek
- Her yerde aynı ortam
- Hızlı deployment
- Resource efficiency

### Container Orchestration
**Araç:** Kubernetes, Docker Swarm
**Neden?**
- Yüksek erişilebilirlik (High Availability)
- Otomatik scaling
- Self-healing
- Load balancing

### CI/CD
**Araç:** GitHub Actions, Jenkins, GitLab CI, CircleCI
**Neden?**
- Otomatik test ve build
- Hızlı feedback
- Manuel hataları azaltmak
- Continuous deployment

### Infrastructure as Code (IaC)
**Araç:** Terraform, CloudFormation, Ansible
**Neden?**
- Infrastructure'ı kod olarak yönetmek
- Tekrar edilebilirlik
- Version control
- Hızlı provisioning

### Monitoring & Logging
**Araç:** Prometheus, Grafana, ELK Stack, Datadog
**Neden?**
- Proaktif problem çözme
- Performance optimization
- User experience tracking
- Compliance

### Configuration Management
**Araç:** Ansible, Chef, Puppet
**Neden?**
- Otomatik configuration
- Consistency
- Scalability
- Security

## 📖 Adım Adım Öğrenme

### Hafta 1-2: Temeller
1. **Git & GitHub**
   - Git komutları
   - Branch stratejileri
   - Pull requests
   - Merge conflicts

2. **Linux Temelleri**
   - Temel komutlar
   - File permissions
   - Process management
   - Networking

3. **Docker Temelleri**
   - Dockerfile yazma
   - Image build etme
   - Container yönetimi
   - Docker Compose

### Hafta 3-4: CI/CD
1. **GitHub Actions**
   - Workflow oluşturma
   - Jobs ve steps
   - Secrets management
   - Matrix builds

2. **Testing**
   - Unit testler
   - Integration testler
   - Test automation

### Hafta 5-6: Kubernetes
1. **Kubernetes Temelleri**
   - Pods, Services, Deployments
   - ConfigMaps, Secrets
   - Namespaces

2. **Advanced Kubernetes**
   - Ingress
   - HPA (Horizontal Pod Autoscaler)
   - StatefulSets
   - DaemonSets

### Hafta 7-8: Infrastructure
1. **Terraform**
   - Provider'lar
   - Resources
   - Variables ve outputs
   - Modules

2. **Cloud Platforms**
   - AWS/Azure/GCP temelleri
   - VPC, Subnets
   - Security Groups
   - Load Balancers

### Hafta 9-10: Monitoring
1. **Prometheus**
   - Metrics collection
   - Query language (PromQL)
   - Alerting rules

2. **Grafana**
   - Dashboard oluşturma
   - Visualization
   - Alerting

## 🎓 Pratik Yapma

### Proje 1: Basit Web App
- Flask/Node.js app
- Dockerize et
- GitHub Actions ile CI/CD

### Proje 2: Multi-container App
- App + Database + Cache
- Docker Compose
- Monitoring ekle

### Proje 3: Kubernetes Deployment
- K8s cluster kur (minikube)
- App'i deploy et
- Service ve Ingress yapılandır

### Proje 4: Full Stack
- Terraform ile infrastructure
- Kubernetes deployment
- CI/CD pipeline
- Monitoring

## 💡 Best Practices

### Docker
- ✅ Multi-stage builds kullan
- ✅ .dockerignore kullan
- ✅ Non-root user kullan
- ✅ Health checks ekle
- ✅ Layer caching optimize et

### Kubernetes
- ✅ Resource limits tanımla
- ✅ Liveness ve readiness probes
- ✅ ConfigMaps ve Secrets kullan
- ✅ Namespace'leri organize et
- ✅ HPA ile auto-scaling

### CI/CD
- ✅ Fast feedback loops
- ✅ Fail fast principle
- ✅ Parallel jobs
- ✅ Artifact caching
- ✅ Security scanning

### Infrastructure
- ✅ Idempotency (Terraform)
- ✅ Version control
- ✅ Modular structure
- ✅ Environment separation
- ✅ State management

## 🔐 Security

1. **Secrets Management**
   - Environment variables
   - Kubernetes Secrets
   - Vault, AWS Secrets Manager

2. **Image Security**
   - Vulnerability scanning
   - Minimal base images
   - Regular updates

3. **Network Security**
   - Security groups
   - Network policies
   - TLS/SSL

4. **Access Control**
   - RBAC (Role-Based Access Control)
   - IAM policies
   - Least privilege principle

## 📊 Monitoring Metrikleri

### Application Metrics
- Request rate
- Error rate
- Response time
- Throughput

### Infrastructure Metrics
- CPU usage
- Memory usage
- Disk I/O
- Network I/O

### Business Metrics
- User count
- Conversion rate
- Revenue
- Feature usage

## 🚀 Deployment Stratejileri

### 1. Blue-Green Deployment
- İki ortam (blue ve green)
- Birinde yeni versiyon
- Switch yapma

### 2. Canary Deployment
- Küçük bir kısma yeni versiyon
- Test et
- Yavaşça genişlet

### 3. Rolling Update
- Eski pod'ları yavaşça değiştir
- Zero downtime
- Kubernetes default

## 📚 Öğrenme Kaynakları

### Dokümantasyon
- [Docker Docs](https://docs.docker.com/)
- [Kubernetes Docs](https://kubernetes.io/docs/)
- [Terraform Docs](https://www.terraform.io/docs)
- [GitHub Actions](https://docs.github.com/en/actions)

### Kurslar
- Linux Academy
- A Cloud Guru
- Udemy DevOps courses
- Pluralsight

### YouTube
- TechWorld with Nana
- DevOps Toolkit
- Kubernetes Official

### Kitaplar
- "The Phoenix Project"
- "The DevOps Handbook"
- "Kubernetes: Up and Running"

## ✅ Checklist

DevOps öğrenirken şunları yapmalısın:

- [ ] Git'i iyi öğren
- [ ] Docker ile pratik yap
- [ ] Bir CI/CD pipeline kur
- [ ] Kubernetes cluster kur (minikube)
- [ ] Terraform ile infrastructure oluştur
- [ ] Monitoring setup yap
- [ ] Bir projeyi baştan sona deploy et
- [ ] Production-like environment kur
- [ ] Security best practices öğren
- [ ] Troubleshooting yap

---

**Başarılar! 🎉**

