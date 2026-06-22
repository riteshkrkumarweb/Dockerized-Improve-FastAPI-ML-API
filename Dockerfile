
# FROM (⭐⭐⭐⭐⭐ REQUIRED)
# Base image on which your image will be built
FROM python:3.12 

# WORKDIR (⭐⭐⭐⭐⭐ IMPORTANT)
# Set current working directory
# Equivalent to: mkdir /app && cd /app
WORKDIR /app


# COPY (⭐⭐⭐⭐⭐ IMPORTANT)
# Copy files from host machine into image
COPY requirement.txt .


# RUN (⭐⭐⭐⭐⭐ IMPORTANT)
# Execute commands while building image
RUN pip install --no-cache-dir -r requirement.txt


# COPY SOURCE CODE
COPY . .

# EXPOSE (⭐⭐⭐⭐ IMPORTANT)
# Document which port application uses
EXPOSE 8000

# CMD (⭐⭐⭐⭐⭐ IMPORTANT)
# Default command executed when container starts , here u write the cmd command to start the project
CMD ["uvicorn","main:app","--host","0.0.0.0","--port","8000"] 

#go to the localhost:8000 to access the server for more read the docker docs all

# ENV (⭐⭐⭐⭐ RUNTIME VARIABLE)
# Environment variables available inside container

#ENV APP_ENV=production
#ENV PORT=8000

# ARG (⭐⭐⭐ BUILD-TIME VARIABLE)
# Available only during image build

#ARG APP_VERSION=1.0

# ADD (⭐⭐ OPTIONAL)
# Similar to COPY but can:
    # 1. Extract tar archives
    # 2. Download files from URLs
    
    # ADD app.tar.gz .
    # ADD https://example.com/file.zip .
    
    
    # USER (⭐⭐⭐⭐ PRODUCTION BEST PRACTICE)
    # Run container as non-root user
    
    # RUN useradd -m appuser
    # USER appuser
    
    


# LABEL (⭐⭐ OPTIONAL)
# Metadata about the image
        
LABEL maintainer="Ritesh"
LABEL version="1.0"
LABEL description="Docker Learning Example"
    
    # VOLUME (⭐⭐ OPTIONAL)
    # Persistent storage location
    
    # VOLUME ["/data"]
    

# HEALTHCHECK (⭐⭐⭐ ADVANCED)
# Docker checks whether application is healthy

# HEALTHCHECK --interval=30s --timeout=10s --start-period=5s \
# CMD curl --fail http://localhost:8000 || exit 1


# ENTRYPOINT (⭐⭐⭐⭐ IMPORTANT)
# Fixed executable

# ENTRYPOINT ["python"]

