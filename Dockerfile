FROM openjdk:21-jdk-slim

# Set environment variable for Render
ENV MB_JETTY_PORT=$PORT

# Expose the Render-assigned port
EXPOSE $PORT

# Download the latest Metabase jar
ADD https://downloads.metabase.com/v0.52.5/metabase.jar /app/metabase.jar

WORKDIR /app

# Start Metabase using the port Render assigns
ENTRYPOINT ["java", "-jar", "/app/metabase.jar"]
