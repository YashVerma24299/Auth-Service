# Use Amazon Corretto 21
FROM amazoncorretto:21

WORKDIR /app

# Copy the JAR file from the host to the container
COPY app/build/libs/app-1.0.0.jar /app/authservice.jar

# Expose the port that your Java service listens on
EXPOSE 9898

# Set the entry point for the container
ENTRYPOINT ["java", "-jar", "/app/authservice.jar"]