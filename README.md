# Dockerization for Barber-Appointment-Booking-platform

This project is a Java Swing application (NetBeans/Ant). The provided Dockerfiles build the project with Ant and run the produced JAR. Because the app is a desktop GUI, you must run an X server on your host (Windows) and forward X11 to the container.

Prerequisites
- Docker Desktop (with WSL2 backend) — you said Docker + WSL are installed.
- An X server on Windows: e.g., VcXsrv or X410.

Build the image

```bash
cd "Barber-Appointment-Booking-platform"
docker build -t barberbook:latest .
```

Run the container (Windows + VcXsrv)

1. Start VcXsrv (select "Multiple windows", check "Disable access control" to allow connections from container — less secure, or configure access properly).
2. Run container using host networking helper for DISPLAY:

```powershell
# Option A: Use host.docker.internal (works on Docker for Windows)
docker run --rm -e DISPLAY=host.docker.internal:0.0 -v /tmp/.X11-unix:/tmp/.X11-unix barberbook:latest

# Option B: If using WSL, determine host IP and use it as DISPLAY:
# In WSL2: export DISPLAY=$(cat /etc/resolv.conf | grep nameserver | awk '{print $2}'):0
# Then run (from WSL shell):
docker run --rm -e DISPLAY=$DISPLAY -v /tmp/.X11-unix:/tmp/.X11-unix barberbook:latest
```

Run with Docker Compose

```bash
# If DISPLAY is defined in your shell, compose will pass it through
docker-compose up --build
```

Notes & troubleshooting
- On Windows you typically need an X server (VcXsrv/X410). If the GUI doesn't appear, check firewall and X server settings (disable access control for quick test).
- `network_mode: host` in compose can simplify DISPLAY on Linux, but it doesn't work the same on Windows; the compose provided here uses the `DISPLAY` env variable and X socket mount.
- If Ant build fails inside the image due to missing native libs, install required packages in the Dockerfile (edit before building).

Files added
- `Dockerfile` — builds with OpenJDK 8 and Ant and runs `dist/BarberBook.jar`.
- `docker-compose.yml` — convenience compose file (passes `DISPLAY`).
- `.dockerignore` — excludes build outputs and IDE files.

If you want a VNC-based container (for remote desktop access) instead of X11 forwarding, I can add a second Dockerfile that installs a lightweight window manager and a VNC server.

nuko nuko 