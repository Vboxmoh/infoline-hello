# Image officielle Java + Spring Boot
FROM eclipse-temurin:17-jdk


# Copier les fichiers du projet
COPY pom.xml .
COPY src ./src

# Installer Maven et construire le projet
RUN apt-get update && apt-get install -y maven && \
    mvn clean package -DskipTests

# Exposer le port 8080 (modifiable)
EXPOSE 8080

# Lancer lapplication
CMD ["java","-jar", "target/hello-1.0-SNAPSHOT.jar"]
