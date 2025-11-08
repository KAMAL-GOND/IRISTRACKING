# Use official Python 3.10 slim image
FROM python:3.10-slim

# Install system dependencies required for OpenCV, MediaPipe, and video capture
RUN apt-get update && apt-get install -y \
    libgl1 \
    libglib2.0-0 \
    libgl1-mesa-glx \
    libopencv-core-dev \
    libopencv-videoio-dev \
    v4l-utils \
    && rm -rf /var/lib/apt/lists/*

# Set working directory inside container
WORKDIR /app

# Copy dependency list first (for layer caching)
COPY requirements.txt /app/

# Install Python dependencies
RUN pip install --upgrade pip && pip install --no-cache-dir -r requirements.txt

# Copy the rest of your files
COPY . /app

# Run your Python script
CMD ["python", "app.py"]
