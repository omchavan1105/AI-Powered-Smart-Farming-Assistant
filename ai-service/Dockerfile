FROM python:3.11-slim

# Non-root user required by Hugging Face Spaces (uid 1000) and safe for Render/Docker
RUN useradd -m -u 1000 user
ENV HOME=/home/user \
    PATH=/home/user/.local/bin:$PATH \
    KERAS_HOME=/tmp/.keras \
    MPLCONFIGDIR=/tmp/matplotlib \
    TF_CPP_MIN_LOG_LEVEL=2

WORKDIR /app

# Install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application files with non-root ownership
COPY --chown=user:user . .

USER user

# Verify pre-trained model artifact loads cleanly
RUN python -c "from models.architecture import CropDiseaseClassifierModel; m = CropDiseaseClassifierModel(); assert m.pipeline is not None"

# Default to 7860 for Hugging Face Spaces while still respecting Render's $PORT
EXPOSE 7860 8000

CMD ["sh", "-c", "uvicorn main:app --host 0.0.0.0 --port ${PORT:-7860}"]
