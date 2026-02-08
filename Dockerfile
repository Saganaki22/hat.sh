FROM node:alpine as builder

WORKDIR /app

COPY package*.json ./

RUN npm install

COPY . ./

ENV NEXT_TELEMETRY_DISABLED 1

RUN npm run build


FROM nginx:1.29.5-alpine3.23

COPY --from=builder /app/out /usr/share/nginx/html

EXPOSE 3991

ENTRYPOINT ["nginx", "-g", "daemon off;"]