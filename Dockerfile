FROM ruby:2.4.1-slim

RUN echo "deb http://archive.debian.org/debian/ stretch main" > /etc/apt/sources.list && \
    echo "deb http://archive.debian.org/debian-security stretch/updates main" >> /etc/apt/sources.list && \
    apt-get -o Acquire::Check-Valid-Until=false update && \
    apt-get install -y --allow-unauthenticated --no-install-recommends \
      build-essential \
      libpq-dev \
      nodejs \
      imagemagick \
      shared-mime-info \
      git && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY Gemfile Gemfile.lock* ./
RUN gem install bundler -v 1.17.3 && \
    bundle _1.17.3_ lock --update=mimemagic && \
    bundle _1.17.3_ install --jobs 4

COPY . .

EXPOSE 3000

CMD ["bash", "-c", "rm -f tmp/pids/server.pid && bundle exec rails server -b 0.0.0.0"]
