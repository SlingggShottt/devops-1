# Base image
FROM python 

# Working directory 
WORKDIR /app

# Install the requirements 
COPY . .
RUN pip install -r requirements.txt

# Set environment variables
ENV FLASK_APP=app.py
ENV FLASK_RUN_HOST=0.0.0.0
ENV FLASK_RUN_PORT=5000

# Set the port
EXPOSE 5000

# Run the app
CMD ["flask", "run"]