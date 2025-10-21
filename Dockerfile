# Use official Python runtime as base image
FROM python:3.11-slim

# Set working directory in container
WORKDIR /app

# Copy the Python script into container
COPY hello.py .

# Make the script executable
RUN chmod +x hello.py

# Run the script when container launches
CMD ["python3", "hello.py"]
