# Use Python 3.11 slim image as base
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Install system dependencies if needed
RUN apt-get update && apt-get install -y \
    --no-install-recommends \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements first for better caching
COPY requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy application code
COPY server.py .

# Copy static files
COPY static/ ./static/

# Create a non-root user for security
RUN useradd --create-home --shell /bin/bash webserver && \
    chown -R webserver:webserver /app

# Switch to non-root user
USER webserver

# Expose port
EXPOSE 80

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD python -c "import urllib.request; urllib.request.urlopen('http://localhost:80')" || exit 1

# Set environment variables
ENV PORT=80
ENV HOST=0.0.0.0
ENV STATIC_DIR=./static

# Command to run the application
CMD ["python", "server.py"]
