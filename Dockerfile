FROM eclipse-temurin:21-jdk AS build
WORKDIR /app
COPY src/Main.java .
RUN javac Main.java

FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /app/Main.class /app/Main.class
COPY --from=build /app/Main\$TextHandler.class /app/Main\$TextHandler.class
EXPOSE 8080
ENV PORT=8080
CMD ["java", "Main"]
