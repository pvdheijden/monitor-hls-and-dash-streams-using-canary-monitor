# Use Python 3.9 slime as base image
FROM python:3.9-slim

# Set working directory
WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    gcc \
    libxml2-dev \
    libxslt-dev \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements and install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application code
COPY . .

# Create necessary directories
RUN mkdir -p logs archive origins configs

# Expose Prometheus port
EXPOSE 8000

# Set environment variable for Prometheus multiprocess directory
ENV PROMETHEUS_MULTIPROC_DIR=/app/prom_metrics

# Run the monitor
ENTRYPOINT ["python", "canarymonitor.py"]
CMD ["-jl"]
