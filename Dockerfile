#Image base
FROM python:3.11-slim

#carpeta de trabajo
WORKDIR /app

#copiar dependencias e instalarlas
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

#copiar codigo
COPY . .

#Exponer puerto
EXPOSE 5000

#Comando de inicio
CMD ["python", "app.py"]