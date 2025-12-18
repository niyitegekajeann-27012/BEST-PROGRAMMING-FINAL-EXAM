FROM amazoncorretto:8
RUN yum update -y && yum install -y ant libXext libXrender libXtst libXi wget && yum clean all
WORKDIR /app
RUN wget https://repo1.maven.org/maven2/com/mysql/mysql-connector-j/9.4.0/mysql-connector-j-9.4.0.jar -O /app/mysql-connector-j-9.4.0.jar
COPY . .
RUN echo "file.reference.mysql-connector-j-9.4.0.jar=/app/mysql-connector-j-9.4.0.jar" >> nbproject/project.properties
RUN ant jar
CMD ["java", "-jar", "dist/BarberBook.jar"]
