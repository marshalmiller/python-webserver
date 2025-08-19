# Python Web Server Template 🐍

A lightweight, Docker-containerized Python web server for serving static files. Perfect as a template for simple static websites, development servers, or as a base for more complex web applications.

## Features

- ✅ **Lightweight**: Built with Python's standard library HTTP server
- ✅ **Dockerized**: Complete containerization with multi-stage builds
- ✅ **Security**: Non-root user, security headers, and health checks
- ✅ **Logging**: Structured logging with proper formatting
- ✅ **Graceful Shutdown**: Handles SIGINT and SIGTERM signals
- ✅ **Static Files**: Serves HTML, CSS, JS, images, and other static content
- ✅ **Development Ready**: Docker Compose configuration included

## Quick Start

### Using Docker

1. **Build the image:**
   ```bash
   docker build -t python-webserver .
   ```

2. **Run the container:**
   ```bash
   docker run -p 8000:80 python-webserver
   ```

3. **Visit your site:**
   Open http://localhost:8000 in your browser

### Using Docker Compose

1. **Start the service:**
   ```bash
   docker-compose up -d
   ```

2. **View logs:**
   ```bash
   docker-compose logs -f
   ```

3. **Stop the service:**
   ```bash
   docker-compose down
   ```

### Running Locally (without Docker)

1. **Install Python 3.7+**

2. **Run the server:**
   ```bash
   python server.py
   ```

## Project Structure

```
python-webserver/
├── server.py              # Main Python web server
├── Dockerfile             # Container definition
├── docker-compose.yml     # Docker Compose configuration
├── requirements.txt       # Python dependencies
├── static/                # Static files directory
│   ├── index.html         # Sample homepage
│   ├── styles.css         # Sample stylesheet
│   └── script.js          # Sample JavaScript
└── README.md              # This file
```

## Configuration

The server can be configured using environment variables:

| Variable | Default | Description |
|----------|---------|-------------|
| `PORT` | `80` | Port to bind the server |
| `HOST` | `0.0.0.0` | Host address to bind |
| `STATIC_DIR` | `./static` | Directory containing static files |

### Example with custom configuration:

```bash
docker run -p 3000:80 -e PORT=80 -e STATIC_DIR=/app/www python-webserver
```

## Customization

### Adding Your Content

1. **Replace the sample files** in the `static/` directory with your own:
   - `index.html` - Your main page
   - `styles.css` - Your stylesheets
   - `script.js` - Your JavaScript
   - Add images, fonts, or other assets

2. **Rebuild the container:**
   ```bash
   docker build -t my-website .
   docker run -p 8000:80 my-website
   ```

### Development Mode

For development, you can mount your local static files:

```bash
docker run -p 8000:80 -v $(pwd)/static:/app/static python-webserver
```

Or uncomment the volumes section in `docker-compose.yml`:

```yaml
volumes:
  - ./static:/app/static
```

### Extending the Server

The `server.py` file can be modified to add:
- Custom routing
- API endpoints
- Template rendering
- Database connections
- Authentication

Example: Adding a simple API endpoint:

```python
def do_GET(self):
    if self.path == '/api/status':
        self.send_response(200)
        self.send_header('Content-type', 'application/json')
        self.end_headers()
        self.wfile.write(b'{"status": "ok", "server": "python-webserver"}')
        return
    # Fall back to static file serving
    super().do_GET()
```

## Production Deployment

### Docker Swarm

```bash
docker service create \
  --name webserver \
  --publish 8000:8000 \
  --replicas 3 \
  python-webserver
```

### Kubernetes

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: python-webserver
spec:
  replicas: 3
  selector:
    matchLabels:
      app: python-webserver
  template:
    metadata:
      labels:
        app: python-webserver
    spec:
      containers:
      - name: webserver
        image: python-webserver
        ports:
        - containerPort: 8000
        env:
        - name: PORT
          value: "8000"
---
apiVersion: v1
kind: Service
metadata:
  name: python-webserver-service
spec:
  selector:
    app: python-webserver
  ports:
  - port: 80
    targetPort: 8000
  type: LoadBalancer
```

## Security Considerations

- ✅ Runs as non-root user in container
- ✅ Includes security headers (X-Content-Type-Options, X-Frame-Options, X-XSS-Protection)
- ✅ Health checks for container orchestration
- ✅ Proper signal handling for graceful shutdown

For production use, consider:
- Adding HTTPS/TLS termination
- Implementing rate limiting
- Adding authentication if needed
- Using a reverse proxy (nginx, Apache)

## Troubleshooting

### Port Already in Use
```bash
# Find process using port 8000
lsof -i :8000

# Or use a different port
docker run -p 8080:8000 python-webserver
```

### Permission Denied
Make sure Docker is running and you have proper permissions:
```bash
sudo docker run -p 8000:8000 python-webserver
```

### Container Won't Start
Check the logs:
```bash
docker logs <container-id>
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test with Docker
5. Submit a pull request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Related Projects

- [nginx-static](https://github.com/example/nginx-static) - nginx-based static server
- [node-static-server](https://github.com/example/node-static) - Node.js static server
- [go-fileserver](https://github.com/example/go-fileserver) - Go-based file server

---

**Made with ❤️ using Python & Docker**