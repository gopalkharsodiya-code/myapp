FROM nginx:alpine

# Set correct working directory
WORKDIR /usr/share/nginx/html

# Remove default nginx files
RUN rm -rf *

# Copy your app
COPY index.html .

# (Optional) custom nginx config
# COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
