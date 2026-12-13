# OS Class Project — Campus Lost & Found

## Docker & Kubernetes Deployment

A lightweight interactive web application for a campus Lost & Found system, containerized using Docker and deployed on Kubernetes with three replicas.

## Project Structure

```text
campus_lost_found/
├── app/
│   └── index.html
├── k8s/
│   └── deployment.yaml
├── .dockerignore
├── .gitignore
├── Dockerfile
└── README.md
```

- `app/` — Application HTML, CSS, and JavaScript files.
- `Dockerfile` — Builds the web application using `nginx:alpine`.
- `k8s/deployment.yaml` — Kubernetes Deployment configured with 3 replicas (Pods).

## Docker Hub Image

**Image:** `walaalea/campus-lost-found:v1`

**Docker Hub:** https://hub.docker.com/r/walaalea/campus-lost-found

## Step 1: Build & Test Locally with Docker

Make sure Docker Desktop is running and open a terminal in the project directory.

```bash
# Build the Docker image
docker build -t walaalea/campus-lost-found:v1 .

# Run a container locally and map port 8080 to port 80
docker run -d -p 8080:80 --name campus-lost-found-test walaalea/campus-lost-found:v1

# Verify the container is running
docker ps
```

Open http://localhost:8080 in your browser to confirm that the application loads.

Optional: stop and remove the local test container:

```bash
docker stop campus-lost-found-test
docker rm campus-lost-found-test
```

## Step 2: Push the Image to Docker Hub

Log in to Docker Hub:

```bash
docker login
```

Push the image:

```bash
docker push walaalea/campus-lost-found:v1
```

The image is available at:

https://hub.docker.com/r/walaalea/campus-lost-found

## Step 3: Set Up Kubernetes with Docker Desktop

This project uses the local Kubernetes cluster provided by Docker Desktop.

1. Open Docker Desktop.
2. Navigate to **Settings → Kubernetes**.
3. Enable Kubernetes or create a cluster, depending on your Docker Desktop version.
4. Apply the changes and wait for the cluster to become ready.

Verify Kubernetes:

```bash
kubectl version --client
kubectl config get-contexts
kubectl get nodes
```

If necessary, select the Docker Desktop context:

```bash
kubectl config use-context docker-desktop
```

The Kubernetes node should show a `Ready` status.

## Step 4: Deploy the Application (3 Replicas)

Make sure `k8s/deployment.yaml` references the Docker Hub image:

```yaml
image: walaalea/campus-lost-found:v1
```

The Deployment must specify:

```yaml
replicas: 3
```

Apply the Deployment:

```bash
kubectl apply -f k8s/deployment.yaml
```

Verify the Deployment, ReplicaSet, and Pods:

```bash
kubectl get deployments
kubectl get replicasets
kubectl get pods -o wide
```

Three Pods should be running.

## Step 5: Access the Application

Use Kubernetes port-forwarding to access the application locally:

```bash
kubectl port-forward deployment/campus-lost-found-deployment 8080:80
```

Keep the terminal running and open:

http://localhost:8080

This forwards local port `8080` to port `80` on a Pod managed by the Deployment.

## Step 6: Test Kubernetes Self-Healing

Kubernetes Deployments maintain the desired number of Pods.

First, list the Pods:

```bash
kubectl get pods
```

Delete one Pod using its name:

```bash
kubectl delete pod <POD_NAME>
```

List the Pods again:

```bash
kubectl get pods
```

Kubernetes automatically creates a replacement Pod to maintain the configured replica count of three.

## Step 7: Push the Project to GitHub

Create a new GitHub repository, then open a terminal in the project directory.

```bash
git init
git add .
git commit -m "Initial commit: Campus Lost and Found Docker and Kubernetes project"
git branch -M main
git remote add origin https://github.com/<YOUR_GITHUB_USERNAME>/<YOUR_REPO_NAME>.git
git push -u origin main
```

Replace the GitHub placeholders with your own username and repository name.

## Technologies Used

- HTML, CSS, JavaScript
- Docker
- Nginx Alpine
- Docker Hub
- Kubernetes
- Docker Desktop Kubernetes
- Git and GitHub

## Project Deliverables

- [x] Dockerfile
- [x] Docker image built and tested locally
- [x] Docker Hub image pushed
- [x] Kubernetes Deployment YAML
- [x] Three Kubernetes replicas
- [x] Application accessed through port-forwarding
- [x] Kubernetes self-healing demonstrated
- [ ] GitHub repository link
