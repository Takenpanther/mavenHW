# Use a lightweight Java runtime matching your pom.xml Java version (e.g., 17 or 21)
FROM eclipse-temurin:17-jre-alpine

# Set the working directory inside the container
WORKDIR /app

# Copy the built JAR from Maven's target/ directory into the container
COPY target/*.jar app.jar

# Document the port your Java web app listens on (commonly 8080)
EXPOSE 8080

# Start the web application when the container launches
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
