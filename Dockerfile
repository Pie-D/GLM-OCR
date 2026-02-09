# Sử dụng Python 3.12 làm nền tảng
FROM python:3.12-slim

# Cài đặt các thư viện hệ thống cần thiết cho xử lý ảnh và PDF
RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    libgl1 \
    libglib2.0-0 \
    libsm6 \
    libxext6 \
    libxrender-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Sao chép mã nguồn SDK và tệp cấu hình
COPY pyproject.toml setup.py ./
COPY glmocr/ ./glmocr/
COPY resources/ ./resources/

# Cài đặt SDK từ mã nguồn và các phụ thuộc core
RUN pip install --no-cache-dir -e .
RUN pip install --no-cache-dir git+https://github.com/huggingface/transformers.git

# Expose cổng mặc định cho Flask service
EXPOSE 5002

# Chạy dịch vụ Flask server của SDK
CMD ["python", "-m", "glmocr.server", "--host", "0.0.0.0", "--port", "5002"]