FROM python:3.12.7-slim

WORKDIR /app

RUN apt-get update && apt-get install -y \
    libglib2.0-0 \
    fontconfig \
    libsdl2-2.0-0 \
    libsdl2-image-2.0-0 \
    libsdl2-ttf-2.0-0 \
    libx11-6 \
    libxext6 \
    libxrender1 \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

CMD ["python", "-u" , "snakeGame.py"]