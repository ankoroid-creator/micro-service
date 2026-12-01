FROM maven:3.9.6-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
COPY course-service ./course-service
RUN mvn -f course-service/pom.xml clean package -DskipTests

FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
COPY --from=build /app/course-service/target/*.jar app.jar
EXPOSE 8082
ENTRYPOINT ["java", "-Xmx350m", "-Xms128m", "-jar", "app.jar"]
