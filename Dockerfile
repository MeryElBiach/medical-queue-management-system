# =========================
# Stage 1 : Build Maven (Java 21)
# =========================

FROM maven:3.9.6-eclipse-temurin-21 AS builder
WORKDIR /build
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

# =========================
# Stage 2 : Runtime Tomcat (Java 21)
# =========================

FROM tomcat:9.0-jdk21-temurin
LABEL maintainer="Meryem Elbiach"
LABEL project="Gestion Fil d'Attente - Cabinet"
EXPOSE 8080


# Déployer le WAR dans Tomcat
COPY --from=builder /build/target/gestion-fil-d-attente-1.0-SNAPSHOT.war \
/usr/local/tomcat/webapps/clinique.war

CMD ["catalina.sh", "run"]
