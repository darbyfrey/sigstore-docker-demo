FROM ruby:3.2.2

WORKDIR /app

# Copy Gemfile and install dependencies
COPY Gemfile Gemfile.lock ./
RUN bundle install

# Copy application code
COPY . .

# Create non-root user
RUN useradd -m -U app && chown -R app:app /app
USER app

EXPOSE 4567

CMD ["bundle", "exec", "puma", "-C", "puma.rb"]