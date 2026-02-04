# Use the official Python image from Docker Hub
FROM python:3.11-slim

# Set the working directory in the container
WORKDIR /app

# Copy the current directory contents into the container at /app
COPY ./flask_app ./

# Install Flask
RUN pip install --no-cache-dir flask

#COPY requirements.txt .
#RUN pip install --no-cache-dir -r requirements.txt

# Expose the port the app runs on
EXPOSE 5000

# Define environment variable
#ENV FLASK_APP=app.py
#ENV FLASK_RUN_HOST=0.0.0.0

# Run the application
#CMD ["flask", "run"]
CMD ["python", "app.py"]
