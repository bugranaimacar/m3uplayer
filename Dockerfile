# Use a lightweight Nginx image
FROM nginx:alpine

# Copy the static website files to the Nginx html directory
COPY player.html /usr/share/nginx/html/index.html
COPY style.css /usr/share/nginx/html/style.css
COPY app.js /usr/share/nginx/html/app.js

# Expose port 80
EXPOSE 80

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
