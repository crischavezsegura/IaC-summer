FROM node:alpine 
    # Carpeta dentro del contenedor:
WORKDIR /usr/src/app

COPY package.json /usr/src/app/package.json
COPY app.js /usr/src/app/app.js

EXPOSE 3000
CMD ["node", "app.js"]

# docker build -t app1iac
# docker run -itd app1iac