FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY *.py ./
COPY fixtures ./fixtures
RUN useradd --create-home app && mkdir private && chown app private
USER app
EXPOSE 8522
CMD ["streamlit", "run", "app.py", "--server.address", "0.0.0.0", "--server.port", "8522", "--browser.gatherUsageStats", "false"]
