FROM node:19-alpine as  firststage
WORKDIR /venkatesh/node/project/workspace
COPY . .
RUN npm install 


FROM firststage as final
RUN npm install --production
CMD ["node","server.js"]

