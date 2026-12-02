FROM python:3.13-slim 

#puts in app folder in root and changes my directory to /app
WORKDIR /app/

# source - backend -> backend 
#backend is copied to /app/backend, but i am still in /app 
COPY backend backend

# When python commands are running our path is in app/backend 
# Instead of installing a package --> keep structure as it is for the imports 
ENV PYTHONPATH=/app/backend 

#install uv 
RUN pip install --no-cache-dir uv

#Change directory to /app/backend/src/backend 
# To reach api.py 
WORKDIR /app/backend/src/backend 

# install packages 
# Exclude dev packages 
RUN uv sync --no-dev 

#Runs the api  
CMD [ "uv", "run", "uvicorn", "api:app", "--host", "0.0.0.0", "--port", "8000" ]

