FROM klakegg/hugo:0.92.2-ext-alpine AS build
WORKDIR /src
COPY . /src
RUN hugo --minify --themesDir themes

FROM nginx:alpine
COPY --from=build /src/public /usr/share/nginx/html
EXPOSE 80
