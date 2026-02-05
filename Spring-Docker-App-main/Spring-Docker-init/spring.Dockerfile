# IMAGEN MODELO
FROM eclipse-temurin:17.0.17_10-jdk-alpine-3.23

# INFORMAR EL PUERTO DONDE SE LEVANTARA LA APLICACION (INFORMATIVO)
EXPOSE 8080

# DEFINIR DIRECTORIO RAIZ DE NUESTRO CONTENEDOR
WORKDIR /app

# DECLARAR EL ARGUMENTO QUE VIENE DE docker-compose
# Recibir el ARG desde docker-compose
ARG PROJECT_JAR
# El valor pasa a ser una variable de entorno disponible cuando se ejecuta el contenedor.
ENV PROJECT_JAR=${PROJECT_JAR}

# COPIAR EL CÓDIGO FUENTE DENTRO DEL CONTENEDOR
COPY ./compilados /app/compilados

# CREAR DIRECTORIO DE CONFIGURACIÓN EN EL CONTENEDOR
RUN mkdir -p /config

# LEVANTAR LA APLICACIÓN CUANDO SE INICIE EL CONTENEDOR
# CMD ["java", "-jar", "/root/target/SpringDocker-0.0.1-SNAPSHOT.jar"]
# Se utiliza '"sh", "-c",' porque solo asín se expanden variables de entorno dentro de CMD.
CMD ["sh", "-c", "java -jar /app/compilados/${PROJECT_JAR}.jar"]