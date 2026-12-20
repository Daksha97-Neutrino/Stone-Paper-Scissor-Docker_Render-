
# 1. Get Python environment
FROM python:3.12-slim

# 2. Create working directory
WORKDIR /app

# 3. Copy requirements file
COPY requirements.txt .

# 4. Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# 5. Copy complete project
COPY . .

# 6. Set application port
EXPOSE 5000

# 7. Start Flask application using Gunicorn
CMD ["sh", "-c", "gunicorn --bind 0.0.0.0:${PORT:-5000} app:app"]
