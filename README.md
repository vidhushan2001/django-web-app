# Django Application Deployment using Docker, Kubernetes (K8s), Minikube & NGINX Ingress

## Project Overview

This project demonstrates containerization and deployment of a Python Django application using Docker and Kubernetes (K8s) on a local Minikube cluster.

The Django application is containerized using a custom Docker image and deployed through a Kubernetes Deployment with three replicas.

A NodePort Service is configured to expose the application outside the Kubernetes cluster, while an NGINX Ingress Controller handles hostname-based and path-based HTTP routing.

The main objective of this project is to understand containerization, application orchestration, replica management, service exposure, and external traffic routing in Kubernetes.

## Architecture

```text
                 External Client
                       |
                       |
              http://foo.bar.com/demo
                       |
                       v
              NGINX Ingress Controller
                       |
                       v
               Kubernetes Service
                  (NodePort)
                       |
                       v
              Django Deployment
                 (3 Replicas)
                       |
          +------------+------------+
          |            |            |
          v            v            v
       Pod 1         Pod 2         Pod 3
          |            |            |
          +------------+------------+
                       |
                 Django App
                 Port: 8000
```

## Technologies Used

- Python (Django)
- Docker
- Kubernetes (Minikube)
- NGINX Ingress Controller (Load Balancer)
- YAML 
- Linux (Ubuntu)

## Project Components

### 1. Docker – Application Containerization

- Created a custom Dockerfile for the Django application.
- Built a Docker image containing the application and its dependencies.
- Published the custom Docker image to Docker Hub.

**Docker Hub Image:**

`vidhushan2001/django-web-app:v1`

[View Docker Image on Docker Hub](https://hub.docker.com/r/vidhushan2001/django-web-app)

### 2. Kubernetes Deployment – Application Management

- Created a Kubernetes Deployment configuration.
- Configured three replicas of the Django application.
- Used Kubernetes Deployment to manage the desired number of Pods.
- Verified the running Pods and their IP addresses.

### 3. NodePort Service – Application Exposure

- Created a Kubernetes Service using the NodePort type.
- Configured the Service to expose the Django application.
- Connected the Service to the application Pods through label selectors.
- Configured the target port to forward traffic to the Django container on port 8000.

### 4. NGINX Ingress Controller – Traffic Routing

- Configured an NGINX Ingress Controller in Minikube.
- Created Ingress rules for hostname-based and path-based routing.
- Configured local hostname resolution using the hosts file.
- Routed incoming HTTP requests to the appropriate Kubernetes Service.

**Configured Hostname:** `foo.bar.com`

**Application Path:** `/demo`

**Application URL:** `http://foo.bar.com/demo`

## Repository Structure

```text
python-web-app/
│
├── Dockerfile
├── requirements.txt
├── README.md
│
├── devops/
│   └── ...
│
└── Kubernetes-Resources/
    │
    ├── Deployment/
    │   └── deployment.yml
    │
    ├── Service/
    │   └── service.yml
    │
    └── Ingress/
        └── ingress.yml
```

*Note: Adjust the Kubernetes YAML filenames above if your actual filenames are different.*

---

# Getting Started

There are three ways to explore and run this project.

## Option 1: Pull the Pre-built Docker Image

The pre-built Django application image is available on Docker Hub.

**Docker Hub Repository:**

https://hub.docker.com/r/vidhushan2001/django-web-app

### Step 1: Pull the Docker Image

```bash
docker pull vidhushan2001/django-web-app:v1
```

### Step 2: Run the Container

```bash
docker run -d -p 8000:8000 vidhushan2001/django-web-app:v1
```

### Step 3: Access the Application

Open your browser:

```text
http://localhost:8000/demo
```

Alternatively, use:

```bash
curl http://localhost:8000/demo
```

## Option 2: Build the Docker Image Using Dockerfile

If you prefer building the image yourself instead of pulling the pre-built image, follow these steps.

### Step 1: Clone the Repository

```bash
git clone https://github.com/vidhushan2001/django-web-app.git
```

### Step 2: Navigate to the Project Directory

```bash
cd django-web-app
```

### Step 3: Build the Docker Image

```bash
docker build -t django-web-app:v1 .
```

### Step 4: Run the Container

```bash
docker run -d -p 8000:8000 django-web-app:v1
```

### Step 5: Access the Application

```text
http://localhost:8000/demo
```

---

# Deploying on Minikube

## Prerequisites

Make sure the following tools are installed:

- Docker
- Minikube
- kubectl
- Helm (if required for your Ingress Controller installation)

## Step 1: Start Minikube

```bash
minikube start
```

Check the cluster status:

```bash
minikube status
```

## Step 2: Make the Docker Image Available to Minikube

If you built the image locally:

```bash
minikube image load django-web-app:v1
```

Alternatively, if using the published Docker Hub image, Kubernetes can pull it from the registry.

## Step 3: Deploy the Django Application

Apply the Deployment configuration:

```bash
kubectl apply -f Kubernetes-Resources/deployment.yml
```

Verify the Pods:

```bash
kubectl get pods -o wide
```

Expected result: Three Django application Pods running.

## Step 4: Create the NodePort Service

Apply the Service configuration:

```bash
kubectl apply -f Kubernetes-Resources/service.yml
```

Verify the Service:

```bash
kubectl get svc
```

## Step 5: Configure NGINX Ingress Controller

Enable the Minikube Ingress addon if it is not already enabled:

```bash
minikube addons enable ingress
```

Verify the Ingress Controller:

```bash
kubectl get pods -n ingress-nginx
```

## Step 6: Apply the Ingress Configuration

```bash
kubectl apply -f Kubernetes-Resources/ingress.yml
```

Verify the Ingress resource:

```bash
kubectl get ingress
```

Inspect its configuration:

```bash
kubectl describe ingress
```

## Step 7: Configure Local Hostname Resolution

Add the Minikube IP address and configured hostname to your hosts file.

First, retrieve the Minikube IP:

```bash
minikube ip
```

For Ubuntu / WSL:

```bash
sudo vim /etc/hosts and add (at bottom) {<INGRESS_ADDRESS or MINIKUBE_IP> foo.bar.com } save and exit.
```

## Step 8: Access the Django Application Through Ingress

Test the hostname-based and path-based routing:

```bash
curl -L http://foo.bar.com/demo
```

The Django application should return its HTTP response.

---

# Useful Kubernetes Commands

### View Running Pods

```bash
kubectl get pods -o wide
```

### View Deployments

```bash
kubectl get deployments
```

### View Services

```bash
kubectl get svc
```

### View Ingress Resources

```bash
kubectl get ingress
```

### View Ingress Controller Pods

```bash
kubectl get pods -n ingress-nginx
```

### View All Resources

```bash
kubectl get all
```

### View Pod Logs

```bash
kubectl logs <pod-name>
```

### Describe Deployment

```bash
kubectl describe deployment <deployment-name>
```

---

# Key Learnings

Through this project, I gained hands-on experience with:

- Containerizing Python Django applications using Docker.
- Building and publishing custom Docker images to Docker Hub.
- Deploying containerized applications on Kubernetes.
- Managing multiple application replicas using Deployments.
- Understanding Kubernetes Services and NodePort exposure.
- Understanding Service-to-Pod communication.
- Configuring NGINX Ingress Controller.
- Implementing hostname-based and path-based routing.
- Configuring local hostname resolution.
- Understanding how external HTTP traffic reaches applications running inside a Kubernetes cluster.

## Project Status

Successfully deployed a containerized Django application on a local Minikube cluster with:

- A custom Docker image published to Docker Hub.
- A Kubernetes Deployment configured with three replicas.
- A NodePort Service for application exposure.
- An NGINX Ingress Controller for hostname-based and path-based routing.
- Successful application access through the configured hostname.

## Author

**Vidhushan**

GitHub: https://github.com/vidhushan2001

Docker Hub: https://hub.docker.com/u/vidhushan2001

LinkedIn: https://linkedin.com/in/vidhushan-david

---

If you find this project useful, feel free to explore the repository and share your feedback!
