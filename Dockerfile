FROM openjdk:17
WORKDIR /appContainer
COPY ./target/spring-app.jar /appContainer
EXPOSE 8080
CMD ["java","-jar","spring-app.jar"]