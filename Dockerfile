# -----------------------------------------------
# Dockerfile -- Portfolio (Number Guessing Game)
# Single-stage build for a pure static HTML file
# -----------------------------------------------

FROM nginx:1.27-alpine

# Metadata labels
LABEL org.opencontainers.image.title="Portfolio - Number Guessing Game"
LABEL org.opencontainers.image.description="A simple number guessing game as a static HTML page"
LABEL org.opencontainers.image.version="1.0.0"

# Nginx listens on port 80 by default
EXPOSE 80

# Copy static assets into nginx's web root
COPY index.html /usr/share/nginx/html/index.html
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Healthcheck: verify nginx responds on the health endpoint
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD wget -qO- http://localhost:8080/healthz || exit 1

# nginx:alpine already runs nginx as a non-root user by default
CMD ["nginx", "-g", "daemon off;"]
