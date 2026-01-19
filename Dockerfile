# FROM python:3.10-slim

# WORKDIR /app
# COPY requirements.txt .
# RUN pip install -r requirements.txt

# COPY . .
# CMD ["python", "app.py"]


FROM python:3.10-slim

WORKDIR /app

RUN apt-get update && apt-get install -y python3-venv \
    && rm -rf /var/lib/apt/lists/*

RUN python -m venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"

COPY requirements.txt .
RUN pip install --upgrade pip && pip install -r requirements.txt

COPY . .
CMD ["python", "app.py"]

