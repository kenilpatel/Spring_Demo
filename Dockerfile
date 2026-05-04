# Stage 1: Build the application
FROM eclipse-temurin:25-jdk-jammy AS build
WORKDIR /app
COPY . .
# Make sure the Gradle wrapper is executable
RUN chmod +x ./gradlew
# Build the JAR file
RUN ./gradlew bootJar --no-daemon

# Stage 2: Run the application
FROM eclipse-temurin:25-jre-jammy
WORKDIR /app
# Copy the built artifact from the build stage
COPY --from=build /app/build/libs/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]