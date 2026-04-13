# Base image
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Install dependencies first (better layer caching)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy entire project
COPY . .

# Make sure .env is loaded at runtime (not baked in)
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

# Expose port (adjust if your ui_server uses a different port)
EXPOSE 8000

# Run the app
CMD ["python", "main.py"]