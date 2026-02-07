1️⃣0️⃣ Cara Menjalankan

Development:

docker compose up --build


Production:

docker build -t myapp:latest .
docker compose -f docker-compose.yml -f docker-compose.prod.yml up -d


🔥 Image sama, config beda
🔥 Dev ≈ Prod
