FROM openjdk:17
WORKDIR /app
COPY target/*.jar spring.jar
EXPOSE 8080
CMD ["java","-jar","spring.jar"]

