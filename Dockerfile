# Force Python 3.10
FROM python:3.10-slim

# Set working directory
WORKDIR /app

# Install dependencies (Forcing sentence-transformers first to bypass cache issues)
COPY requirements.txt .
RUN pip install --no-cache-dir sentence-transformers
RUN pip install --no-cache-dir -r requirements.txt

# Copy app code
COPY . .

# Expose port
EXPOSE 8000

# Run app
CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]