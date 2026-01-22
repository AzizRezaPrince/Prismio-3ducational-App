# Use a lightweight Flutter SDK image to build the app
FROM cirrusci/flutter:stable as build

# Set working directory
WORKDIR /app

# Copy pubspec.yaml and pubspec.lock to leverage Docker cache
COPY pubspec.yaml pubspec.lock ./
# Install dependencies
RUN flutter pub get

# Copy the rest of the application code
COPY . .

# Generate environment variables
RUN flutter pub run build_runner build --delete-conflicting-outputs

# Generate localization files
RUN flutter gen-l10n

# Build the Flutter web application
RUN flutter build web --release

# Use a lightweight Nginx image to serve the built app
FROM nginx:alpine

# Copy the built web app from the build stage to Nginx's public directory
COPY --from=build /app/build/web /usr/share/nginx/html

# Expose port 80
EXPOSE 80

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
