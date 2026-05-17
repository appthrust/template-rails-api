FROM ruby:3.3-alpine
WORKDIR /app
RUN apk add --no-cache build-base postgresql-dev tzdata yaml-dev
COPY Gemfile ./
RUN bundle install
COPY . .
ENV RAILS_ENV=production RAILS_LOG_TO_STDOUT=true SECRET_KEY_BASE=appthrust-dev-secret
EXPOSE 3000
CMD ["bundle", "exec", "ruby", "bin/rails", "server", "-b", "0.0.0.0", "-p", "3000"]
