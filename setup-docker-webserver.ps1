# PowerShell script to set up Docker Nginx web server

# Create (or recreate) the project folder
$projectPath = "$PWD\docker-webserver"
if (Test-Path $projectPath) {
    Remove-Item -Recurse -Force $projectPath
}
New-Item -ItemType Directory -Path $projectPath
Set-Location $projectPath

# Create index.html
@"
<!DOCTYPE html>
<html>
  <head><title>Docker Web Server</title></head>
  <body><h1>Hello from Docker Nginx Server!</h1></body>
</html>
"@ | Set-Content -Encoding UTF8 index.html

# Create Dockerfile
@"
FROM nginx:latest
COPY index.html /usr/share/nginx/html/index.html
"@ | Set-Content -Encoding UTF8 Dockerfile

# Remove existing container if it exists
if ($(docker ps -a --format "{{.Names}}" | Select-String -Pattern "^webserver$")) {
    docker rm -f webserver
}

# Build Docker image
docker build -t my-nginx-server .

# Run Docker container
docker run -d -p 8080:80 --name webserver my-nginx-server

Write-Host "✅ Docker web server is running at http://localhost:8080"
