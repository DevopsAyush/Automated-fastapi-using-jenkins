#Use official python base  image
From python:3.10-slim

#set working directory 
WORKDIR /app

#Copy code 
COPY ./app ./app 
COPY requirements.txt .

#Install Dependencies 
RUN pip install --no-cache-dir -r requirements.txt

# Expose port
EXPOSE 8000

# Run the app
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]