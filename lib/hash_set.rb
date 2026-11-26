# frozen_string_literal: true

require_relative 'hash_map'

# Implements a hash set using a HashMap to store unique keys.
class HashSet
  def initialize(load_factor = 0.75)
    @map = HashMap.new(load_factor)
  end

  def set(key)
    @map.set(key, true)
  end

  def has?(key)
    @map.has?(key)
  end

  def remove(key)
    @map.remove(key)
  end

  def length
    @map.length
  end

  def clear
    @map.clear
  end

  def keys
    @map.keys
  end

  def entries
    keys
  end

  def capacity
    @map.capacity
  end
end
