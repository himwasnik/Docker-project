FROM python:3.10

WORKDIR /app

RUN git clone https://github.com/himwasnik/chat_app.git /app
RUN echo $DB_HOST

# Install dependencies
RUN pip3 install --no-cache-dir django mysqlclient
RUN pip3 install --no-cache-dir -r requirements.txt

EXPOSE 8000

# Start the Django server
#CMD ["python3", "fundoo/manage.py", "runserver", "0.0.0.0:8000"]
CMD ["bash", "-c", "cd fundoo && python3 manage.py migrate && python3 manage.py runserver 0.0.0.0:8000"]
