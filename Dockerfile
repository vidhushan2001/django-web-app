FROM python:3.12.3-slim

WORKDIR /app

COPY requirements.txt .
COPY devops .
RUN pip install -r requirements.txt

ENTRYPOINT ["python3"]
CMD ["manage.py", "runserver", "0.0.0.0:8000"]




