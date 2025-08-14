FROM python:3.10.2
WORKDIR /app
LABEL maintainer="pranav"
COPY . .
RUN pip install -r requirements.txt
ENV FLASK_APP=app.py
ENV FLASk_ENV=development
EXPOSE 5000 
CMD [ "flask", "run", "--host=0.0.0.0" ]
