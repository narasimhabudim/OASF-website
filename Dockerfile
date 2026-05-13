
FROM ubuntu

WORKDIR /home/services

# Install Node.js and npm (use NodeSource or package manager)
RUN apt-get update && \
    apt-get install -y curl && \
    curl -fsSL https://deb.nodesource.com/setup_18.x | bash - && \
    apt-get install -y nodejs

# Copy app files
COPY smile /home/services

# Install project dependencies
RUN npm install

# Expose the required port
EXPOSE 80

# Start the application
CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0", "--port", "80"]

