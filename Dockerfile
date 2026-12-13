# Nginx image based on Alpine Linux
FROM nginx:alpine

# Remove default Nginx static page
RUN rm -rf /usr/share/nginx/html/*

# Copy our custom web application into Nginx's web root
COPY app/ /usr/share/nginx/html/

# Expose port 80 for HTTP traffic
EXPOSE 80

# Start Nginx in the foreground
CMD ["nginx", "-g", "daemon off;"]
