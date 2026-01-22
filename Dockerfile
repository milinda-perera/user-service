FROM eclipse-temurin:21-jre-alpine
WORKDIR /app
COPY target/user-service-*.jar app.jar
EXPOSE 8081
ENV SPRING_PROFILES_ACTIVE=docker
ENTRYPOINT ["java", "-jar", "app.jar"]
