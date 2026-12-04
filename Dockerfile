FROM ruby:2.7.8
COPY --from=node:18 /usr/local/bin/node /usr/local/bin/node
WORKDIR /app
RUN gem install bundler -v 2.4.22
COPY Gemfile Gemfile.lock ./
RUN bundle install
