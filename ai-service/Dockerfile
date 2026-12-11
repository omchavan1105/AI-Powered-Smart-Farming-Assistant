FROM python:3.11-slim

WORKDIR /app

# Install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application files
COPY . .

# Verify pre-trained model artifact loads cleanly
RUN python -c "from models.architecture import CropDiseaseClassifierModel; m = CropDiseaseClassifierModel(); assert m.pipeline is not None"

EXPOSE 8000

CMD ["sh", "-c", "uvicorn main:app --host 0.0.0.0 --port ${PORT:-8000}"]
