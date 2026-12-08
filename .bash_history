sudo apt update -y
clear
sudo apt install docker.io 
docker --version
sudo systemctl enable  --now docker
sudo usermod -aG docker $user
sudo usermod -aG docker $USER
sudo reboot
docker --version
docker run hello-adya
docker run hello-world
curl -LO https://storage.googleapis.com/minikube/releases/latest/minikube-linux-amd64
sudo install minikube-linux-amd64 /usr/local/bin/minikube
rm minikube-linux-amd64
minikube version
sudo snap install kubectl --classic
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
rm kubectl
kubectl version --client
minikube start --driver=docker
minikube status
kubectl get nodes
kubectl create deployment nginx --image=nginx
kubectl get pods
kubectl expose deployment nginx   --type=NodePort   --port=80
kubectl get svc nginx
kubectl port-forward --address 0.0.0.0 service/nginx 8080:80
vim voting-app-pod.yml
vim result-app-pod.yml
vim worker-app-pod.yml
vim redis-pod.yml
newgrp docker
