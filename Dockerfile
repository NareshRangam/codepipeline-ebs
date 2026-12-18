FROM eclipse-temurin:17-jre-alpine
WORKDIR /appContainer
COPY ./target/spring-app.jar /appContainer
EXPOSE 8080
CMD ["java","-jar","spring-app.jar"]