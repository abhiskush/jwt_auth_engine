# frozen_string_literal: true

appraise 'rails-6.1-min' do
  gem 'rails', '= 6.1.0'
end

appraise 'rails-6.1-max' do
  gem 'rails', '= 6.1.7.10'
end

appraise 'rails-7.0-min' do
  gem 'rails', '= 7.0.0'
end

appraise 'rails-7.0-max' do
  gem 'rails', '= 7.0.10'
end

appraise 'rails-7.1-min' do
  gem 'rails', '= 7.1.0'
end

appraise 'rails-7.1-max' do
  gem 'rails', '= 7.1.6'
end

appraise 'rails-7.2-min' do
  gem 'rails', '= 7.2.0'
end

appraise 'rails-7.2-max' do
  gem 'rails', '= 7.2.3.1'
end

appraise 'rails-8.0-min' do
  gem 'rails', '= 8.0.0'
  remove_gem 'sqlite3'

  group :development, :test do
    gem 'sqlite3', '~> 2.1'
  end
end

appraise 'rails-8.0-max' do
  gem 'rails', '= 8.0.5'
  remove_gem 'sqlite3'

  group :development, :test do
    gem 'sqlite3', '~> 2.1'
  end
end

appraise 'rails-8.1-min' do
  gem 'rails', '= 8.1.0'
  remove_gem 'sqlite3'

  group :development, :test do
    gem 'sqlite3', '~> 2.1'
  end
end

appraise 'rails-8.1-max' do
  gem 'rails', '= 8.1.3'
  remove_gem 'sqlite3'

  group :development, :test do
    gem 'sqlite3', '~> 2.1'
  end
end
