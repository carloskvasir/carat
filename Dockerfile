FROM ruby:3.3-alpine

RUN apk add --no-cache build-base tzdata

WORKDIR /workspace

COPY Gemfile Gemfile.lock* ./
RUN bundle config set without 'production' && bundle install

COPY . .

EXPOSE 3000

CMD ["bundle", "exec", "ruby", "app.rb"]
