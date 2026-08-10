# Base image with JDK 21
FROM eclipse-temurin:21-jdk

# Install GUI/X11 dependencies for Java Swing GUI applications
RUN apt-get update && apt-get install -y --no-install-recommends \
    libxext6 \
    libxrender1 \
    libxtst6 \
    libxi6 \
    libxrandr2 \
    fontconfig \
    libfreetype6 \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Copy application source code and libraries
COPY src/ ./src/
COPY lib/ ./lib/

# Compile Java source files into bin directory
RUN mkdir -p bin && javac -cp "lib/*:lib/*/*" -d bin $(find src -name "*.java")

# Set default database environment variables
ENV DB_URL=jdbc:mysql://db:3306/attendance_system \
    DB_USER=root \
    DB_PASSWORD=your_database_password

# Entry point to execute the Java application
CMD ["java", "-cp", "bin:lib/*:lib/*/*", "Main"]
