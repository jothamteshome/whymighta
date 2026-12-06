FROM python:3.14-slim

ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1 \
    PIP_ROOT_USER_ACTION=ignore

WORKDIR /app

# Dependencies first: this layer is reused until pyproject.toml changes
COPY pyproject.toml .
RUN pip install . && rm -rf build *.egg-info

COPY main.py .
COPY cogs/ cogs/
COPY core/ core/
COPY database/ database/
COPY images/ images/
COPY llm/ llm/
COPY models/ models/
COPY utils/ utils/
COPY views/ views/

RUN useradd --system --uid 10001 --no-create-home --shell /usr/sbin/nologin app
USER app

CMD ["python", "main.py"]
