# Use official OpenJDK 17 image as base
FROM openjdk:17-jdk-slim

# Set working directory inside container
WORKDIR /app

# Copy your Spring Boot JAR into container
COPY target/DemoProject-0.0.1-SNAPSHOT.jar app.jar

# Expose the port your app will run on
EXPOSE 8080

# Command to run the app
ENTRYPOINT ["java","-jar","/app/app.jar"]
