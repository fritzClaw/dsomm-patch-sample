# DSOMM Practice: "Reduction of the attack surface" (Level 2)
# Uses a distroless base image — no shell, no package manager, minimal attack surface.
# See: https://github.com/GoogleContainerTools/distroless

# --- Build stage ---
FROM python:3.13-slim AS builder

WORKDIR /app
COPY app/requirements.txt .
RUN pip install --no-cache-dir --prefix=/install -r requirements.txt

# --- Runtime stage (distroless) ---
# DSOMM: distroless images contain only the app and its runtime dependencies.
# No bash, no apt, no curl — drastically reduces exploitable surface area.
FROM gcr.io/distroless/python3-debian12:nonroot

WORKDIR /app

# Copy installed packages from builder
COPY --from=builder /install/lib/python3.13/site-packages /usr/local/lib/python3.13/site-packages
COPY app/ .

EXPOSE 8080

# Run as non-root (distroless nonroot image enforces this)
ENTRYPOINT ["python3", "app.py"]
