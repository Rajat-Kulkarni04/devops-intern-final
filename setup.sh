#!/bin/bash
# DevOps Assessment Quick Setup Script
# This script creates all necessary files for the assessment

echo "🚀 Setting up DevOps Intern Final Assessment..."
echo ""

# Create directory structure
echo "📁 Creating directory structure..."
mkdir -p scripts
mkdir -p .github/workflows
mkdir -p nomad
mkdir -p monitoring
mkdir -p mlflow

# Create hello.py
echo "🐍 Creating hello.py..."
cat > hello.py << 'EOF'
#!/usr/bin/env python3
"""
Simple Hello DevOps script
Author: [Your Name]
Date: October 20, 2025
"""

def main():
    print("Hello, DevOps!")
    print("This is my final assessment project")
    print("Technologies: Git, Docker, CI/CD, Nomad, Monitoring")

if __name__ == "__main__":
    main()
EOF
chmod +x hello.py

# Create sysinfo.sh
echo "📋 Creating sysinfo.sh..."
cat > scripts/sysinfo.sh << 'EOF'
#!/bin/bash
# System Information Script
# Author: Rajat Kulkarni
# Date: October 21, 2025

echo "================================"
echo "   SYSTEM INFORMATION REPORT"
echo "================================"
echo ""

echo "Current User:"
whoami
echo ""

echo "Current Date and Time:"
date
echo ""

echo "Disk Usage:"
df -h
echo ""

echo "================================"
echo "Report Generated Successfully!"
echo "================================"
EOF
chmod +x scripts/sysinfo.sh

# Create Dockerfile
echo "🐳 Creating Dockerfile..."
cat > Dockerfile << 'EOF'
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
EOF

# Create GitHub Actions workflow
echo "⚙️ Creating GitHub Actions workflow..."
cat > .github/workflows/ci.yml << 'EOF'
name: CI

on:
  push:
    branches: [ main, develop ]
  pull_request:
    branches: [ main ]

jobs:
  test:
    runs-on: ubuntu-latest
    
    steps:
    - name: Checkout code
      uses: actions/checkout@v3
      
    - name: Set up Python
      uses: actions/setup-python@v4
      with:
        python-version: '3.11'
        
    - name: Run hello.py
      run: |
        python3 hello.py
        
    - name: Test system info script
      run: |
        chmod +x scripts/sysinfo.sh
        ./scripts/sysinfo.sh
        
  docker:
    runs-on: ubuntu-latest
    needs: test
    
    steps:
    - name: Checkout code
      uses: actions/checkout@v3
      
    - name: Build Docker image
      run: |
        docker build -t hello-devops:latest .
        
    - name: Run Docker container
      run: |
        docker run hello-devops:latest
EOF

# Create Nomad job file
echo "🎯 Creating Nomad job file..."
cat > nomad/hello.nomad << 'EOF'
job "hello-devops" {
  datacenters = ["dc1"]
  type = "service"
  
  group "app" {
    count = 1
    
    network {
      port "http" {
        static = 8080
      }
    }
    
    task "hello" {
      driver = "docker"
      
      config {
        image = "hello-devops:latest"
        ports = ["http"]
      }
      
      resources {
        cpu    = 100
        memory = 128
      }
      
      logs {
        max_files     = 3
        max_file_size = 10
      }
    }
    
    restart {
      attempts = 3
      interval = "5m"
      delay    = "25s"
      mode     = "delay"
    }
  }
}
EOF

# Create Loki setup documentation
echo "📊 Creating Loki setup documentation..."
cat > monitoring/loki_setup.txt << 'EOF'
GRAFANA LOKI SETUP INSTRUCTIONS
================================
Author: Rajat Kulkarni
Date: October 21, 2025

STEP 1: START LOKI
------------------
docker run -d \
  --name=loki \
  -p 3100:3100 \
  grafana/loki:latest \
  -config.file=/etc/loki/local-config.yaml

Verify: curl http://localhost:3100/ready

STEP 2: START PROMTAIL
----------------------
Create promtail-config.yaml and run:
docker run -d \
  --name=promtail \
  -v $(pwd)/promtail-config.yaml:/etc/promtail/config.yaml \
  -v /var/run/docker.sock:/var/run/docker.sock \
  grafana/promtail:latest

STEP 3: QUERY LOGS
------------------
Install LogCLI and query:
logcli query '{container="hello-devops"}' --addr=http://localhost:3100

VERIFICATION
-----------
curl http://localhost:3100/ready
curl http://localhost:3100/metrics
EOF

# Create .gitignore
echo "🚫 Creating .gitignore..."
cat > .gitignore << 'EOF'
# Python
__pycache__/
*.py[cod]
*$py.class
*.so
.Python
venv/
env/

# Docker
.dockerignore

# IDE
.vscode/
.idea/
*.swp
*.swo

# OS
.DS_Store
Thumbs.db

# Logs
*.log
EOF

echo ""
echo "✅ Setup complete! Files created:"
echo "   - hello.py"
echo "   - scripts/sysinfo.sh"
echo "   - Dockerfile"
echo "   - .github/workflows/ci.yml"
echo "   - nomad/hello.nomad"
echo "   - monitoring/loki_setup.txt"
echo "   - .gitignore"
echo ""
echo "🎯 Next steps:"
echo "   1. Update README.md with your name and details"
echo "   2. Initialize Git: git init"
echo "   3. Add files: git add ."
echo "   4. Commit: git commit -m 'Initial commit'"
echo "   5. Create GitHub repo and push"
echo ""
echo "🧪 Test locally:"
echo "   python3 hello.py"
echo "   ./scripts/sysinfo.sh"
echo "   docker build -t hello-devops ."
echo "   docker run hello-devops"
echo ""
echo "Good luck with your assessment! 🚀"