# Dockerfile pro Flask aplikaci "Blážova šifra"

# Použijeme oficiální Python obraz
FROM python:3.9-slim

# Nastavíme pracovní adresář
WORKDIR /app

# Zkopírujeme requirements.txt a nainstalujeme závislosti
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Zkopírujeme zbytek aplikace
COPY . .

# Exponujeme port 5000
EXPOSE 5000

# Spustíme aplikaci pomocí gunicorn
CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:app"]