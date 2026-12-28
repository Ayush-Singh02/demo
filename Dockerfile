
#FROM nginx:alpine
#COPY index.html /usr/share/nginx/html/index.html
#EXPOSE 80
#CMD ["nginx", "-g", "daemon off;"]


#FROM node:18
#WORKDIR /app
#COPY package.json .
#RUN npm install
#COPY app.js .
#EXPOSE 3000
#CMD ["node", "app.js"]

FROM node:22-alpine
WORKDIR /app
COPY app.js .
EXPOSE 3000
CMD ["node", "app.js"]
