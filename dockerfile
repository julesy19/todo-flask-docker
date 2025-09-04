FROM python:3.10-slim

# Installer netcat
RUN apt-get update && apt-get install -y netcat-openbsd && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

EXPOSE 5000

CMD ["bash", "./wait-for-db.sh", "todo-db", "5432", "python", "run.py"]

# Ok  merci pour tous 


# Bonjour tout le monde 
# comment vous saviez ca 
# top !0 