# Spring Boot Dockerized Application
This project demonstrates containerizing a simple Spring Boot application using **Docker** and automating image builds with **GitHub Actions**.  
The app runs inside a Docker container and can be pulled directly from Docker Hub.

## 📌 Project Workflow

1. **Build Spring Boot application**
   mvn clean package

2. **Verify application JAR**
   java -jar target/<your-app>.jar 

3. **Dockerize application**
   Dockerfile used:
   
   FROM openjdk:17
   WORKDIR /app
   COPY target/*.jar spring.jar
   EXPOSE 8080
   CMD ["java","-jar","spring.jar"]

## 🔄 CI/CD with GitHub Actions

A GitHub Actions workflow (`.github/workflows/pipeline.yml`) automates building and pushing the Docker image whenever code is pushed to the `main` branch.
created steps for 
    - name: Checkout repo
    - name: Log in to Docker Hub
    - name: Build and push Docker image

## 🐳 Docker Hub Image

Image available at:
👉 [Docker Hub - kirankomroju/bettersw-demo](https://hub.docker.com/r/kirankomroju/bettersw-demo1)

## 📸 Verification Steps

After running the container, check with:
**docker ps**

**output**

CONTAINER ID   IMAGE                                COMMAND                  CREATED          STATUS          PORTS                                         NAMES
e03bba09166a   kirankomroju/bettersw-demo:latest   "java -jar spring.jar"   49 seconds ago   Up 49 seconds   0.0.0.0:8080->8080/tcp, [::]:8080->8080/tcp   assignment


Now access the application at:
👉 https://studious-disco-x5r95q4g6j6vcp6v9-8080.app.github.dev/

## ✅ Key Learnings

* Utilising GitHub Codespaces
* Packaging a Spring Boot app into a JAR
* Writing a Dockerfile for Java apps
* Building & running Docker containers
* Automating builds & pushes with GitHub Actions
* Running a containerized app in GitHub Codespaces


## 👤 Author

**Kiran Komroju**

* **Docker Hub**: [kirankomroju](https://hub.docker.com/u/kirankomroju)
* **GitHub**: [kirankomroju](https://github.com/kirankomroju)
