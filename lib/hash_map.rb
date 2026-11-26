# frozen_string_literal: true

# Implements a hash map using an array of buckets and separate chaining.
class HashMap
  attr_reader :capacity, :load_factor, :length

  def initialize(load_factor = 0.75)
    unless load_factor.is_a?(Numeric) && load_factor.positive? && load_factor <= 1
      raise ArgumentError, 'Load factor must be greater than 0 and at most 1'
    end

    @load_factor = load_factor
    @capacity = 16
    @length = 0
    @buckets = Array.new(@capacity) { [] }
  end

  def hash(key)
    raise ArgumentError, 'Key must be a String' unless key.is_a?(String)

    hash_code = 0
    prime_number = 31

    key.each_char do |char|
      hash_code = (prime_number * hash_code) + char.ord
    end

    hash_code % @capacity
  end

  def set(key, value)
    index = hash(key)
    bucket = bucket_at(index)
    existing_entry = bucket.find { |entry| entry[0] == key }

    unless existing_entry.nil?
      existing_entry[1] = value
      return value
    end

    grow if (@length + 1).to_f / @capacity > @load_factor

    bucket_at(hash(key)) << [key, value]
    @length += 1

    value
  end

  def get(key)
    bucket = bucket_at(hash(key))
    entry = bucket.find { |item| item[0] == key }
    entry&.last
  end

  def has?(key)
    bucket = bucket_at(hash(key))
    bucket.any? { |entry| entry[0] == key }
  end

  def remove(key)
    bucket = bucket_at(hash(key))
    entry = bucket.find { |item| item[0] == key }

    return nil if entry.nil?

    bucket.delete(entry)
    @length -= 1

    entry[1]
  end

  def clear
    @buckets = Array.new(@capacity) { [] }
    @length = 0
  end

  def keys
    entries.map(&:first)
  end

  def values
    entries.map(&:last)
  end

  def entries
    @buckets.flatten(1)
  end

  private

  def bucket_at(index)
    raise IndexError if index.negative? || index >= @buckets.length

    @buckets[index]
  end

  def grow
    old_entries = entries

    @capacity *= 2
    @buckets = Array.new(@capacity) { [] }
    @length = 0

    old_entries.each do |key, value|
      bucket_at(hash(key)) << [key, value]
      @length += 1
    end
  end
end
