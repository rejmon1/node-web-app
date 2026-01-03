# Build and run with Docker

Build the image (use your Docker Hub username if you want to push):

```bash
docker build -t <your_username>/node-web-app .
```

Run the container (map port 8080):

```bash
docker run -d -p 8080:8080 --name node-web-app <your_username>/node-web-app
```

If you change code, rebuild the image and run a new container.
