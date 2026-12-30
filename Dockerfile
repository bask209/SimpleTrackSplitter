FROM python:3.12-slim-trixie

WORKDIR /src/app

RUN apt-get update \
    && apt-get install -y --no-install-recommends ffmpeg \
    && rm -rf /var/lib/apt/lists/* \
    && useradd --create-home app

COPY requirements.txt .
RUN python -m pip install --no-cache-dir -r requirements.txt

COPY src/simple_track_separator.py .

USER app
CMD ["streamlit", "run", "simple_track_separator.py", "--server.address=0.0.0.0"]
