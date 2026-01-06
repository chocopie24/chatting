# Build stage
FROM maven:3.9.6-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
RUN mvn -B -Dmaven.test.skip=true dependency:go-offline
COPY src src
RUN mvn -B -Dmaven.test.skip=true package

# Run stage
FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /app/target/be-fakedechat-0.0.1-SNAPSHOT.jar app.jar
ENV PORT=4000
EXPOSE 4000
ENTRYPOINT ["java","-jar","app.jar"]
