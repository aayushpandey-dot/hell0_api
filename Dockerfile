# Use official Ruby image (works on M1)
FROM ruby:3.3.4-slim

# Set working directory inside container
WORKDIR /app

# Install dependencies
RUN apt-get update -qq && apt-get install -y build-essential

# Copy Gemfile and install gems
COPY Gemfile Gemfile.lock ./
RUN bundle install

# Copy the entire app
COPY . .

# Expose port 3000 (Rails default)
EXPOSE 3000

# Run Rails server
CMD ["rails", "server", "-b", "0.0.0.0"]
