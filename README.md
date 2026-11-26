# Ruby HashMap and HashSet

A Ruby implementation of a hash map and hash set using separate chaining to handle collisions.

## Features

- HashMap with string keys and arbitrary values
- Separate chaining for collision resolution
- Automatic resizing when the load factor is exceeded
- Rehashing after capacity expansion
- Set, get, has?, remove, length, clear, keys, values, and entries methods
- HashSet implementation supporting unique keys

## Installation

    bundle install

## Run the demonstration

    ruby main.rb

## Run tests

    bundle exec rspec

## Run RuboCop

    bundle exec rubocop

## Technologies

- Ruby
- RSpec
- RuboCop
