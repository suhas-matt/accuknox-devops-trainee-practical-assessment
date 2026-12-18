# Wisecow Application: Containerisation and Kubernetes Deployment

## 1. Project Overview

This project containerises the Wisecow application and deploys it on Kubernetes. It includes automated Docker image building and publishing through GitHub Actions, automatic Kubernetes deployment, and HTTPS communication using TLS.

## Source Application

The Wisecow application used in this project was originally obtained from the following repository:

**Original Repository:** [https://github.com/nyrahul/wisecow](https://github.com/nyrahul/wisecow)

The source application was cloned, containerised using Docker, and deployed on Kubernetes with GitHub Actions CI/CD automation and HTTPS through NGINX Ingress.

**Assessment Repository:** [https://github.com/suhas-matt/accuknox-devops-trainee-practical-assessment](https://github.com/suhas-matt/accuknox-devops-trainee-practical-assessment)

## 2. Technologies Used

- Docker
- Kubernetes
- Minikube
- NGINX Ingress Controller
- GitHub Actions
- Docker Hub
- Ubuntu
- OpenSSL

## 3. Project Structure

```text
Problem_Statement_01/
├── Dockerfile
├── .dockerignore
├── wisecow.sh
├── README.md
└── kubernetes/
    ├── deployment.yaml
    ├── service.yaml
    └── ingress.yaml
```

## 4. Docker Containerisation

The Dockerfile uses Ubuntu 24.04 and installs the required packages:

- fortune-mod
- fortunes-min
- cowsay
- netcat-openbsd

Build the image:

```bash
docker build -t wisecow:1.0 ./Problem_Statement_01
```

Run the container:

```bash
docker run -d --name wisecow-container -p 4499:4499 wisecow:1.0
```

Test the application:

```bash
curl http://localhost:4499
```

## 5. Kubernetes Deployment

The application is deployed using Kubernetes manifests.

- **Deployment:** Runs two Wisecow replicas.
- **Service:** Exposes the application on port 4499.
- **Ingress:** Routes external HTTPS traffic to the application.

Apply the manifests:

```bash
kubectl apply -f Problem_Statement_01/kubernetes/
```

Verify the resources:

```bash
kubectl get deployments
kubectl get pods
kubectl get services
kubectl get ingress
```

## 6. TLS Configuration

An SSL/TLS certificate was generated using OpenSSL and configured as a Kubernetes TLS Secret.

The NGINX Ingress Controller handles HTTPS traffic for:

```text
https://wisecow.local:8443
```

The project uses a self-signed certificate. HTTPS encryption is enabled, but browsers may display a security warning because the certificate is not issued by a publicly trusted Certificate Authority.

## 7. CI/CD Pipeline

GitHub Actions automates the build and deployment process.

The workflow performs these steps:

1. Triggers when changes are pushed to the `main` branch.
2. Checks out the repository.
3. Builds the Docker image.
4. Logs in to Docker Hub using GitHub repository secrets.
5. Pushes the image to Docker Hub using the `latest` tag and Git commit SHA.
6. Starts the deployment job after the build succeeds.
7. Uses a self-hosted GitHub Actions runner to connect to the local Minikube cluster.
8. Updates the Kubernetes Deployment with the new image.
9. Verifies the deployment rollout.

### GitHub Secrets

The following repository secrets are configured:

- `DOCKERHUB_USERNAME`
- `DOCKERHUB_TOKEN`

Sensitive credentials and TLS private keys are not stored in the repository.

## 8. Deployment Verification

Check deployment status:

```bash
kubectl rollout status deployment/wisecow-deployment
```

Check running pods:

```bash
kubectl get pods
```

Test HTTPS:

```bash
curl -k --resolve wisecow.local:8443:127.0.0.1 https://wisecow.local:8443
```

## 9. Docker Hub

Docker image repository:

https://hub.docker.com/r/suhasmattms7701/wisecow

## 10. GitHub Repository

https://github.com/suhas-matt/accuknox-devops-trainee-practical-assessment

## 11. Conclusion

The Wisecow application was successfully containerised and deployed on Kubernetes. GitHub Actions automates Docker image building, publishing, and deployment to Minikube through a self-hosted runner. HTTPS communication is configured through an NGINX Ingress Controller and a Kubernetes TLS Secret.
