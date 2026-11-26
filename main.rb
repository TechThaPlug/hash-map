# frozen_string_literal: true

require_relative 'lib/hash_map'
require_relative 'lib/hash_set'

test = HashMap.new

test.set('apple', 'red')
test.set('banana', 'yellow')
test.set('carrot', 'orange')
test.set('dog', 'brown')
test.set('elephant', 'gray')
test.set('frog', 'green')
test.set('grape', 'purple')
test.set('hat', 'black')
test.set('ice cream', 'white')
test.set('jacket', 'blue')
test.set('kite', 'pink')
test.set('lion', 'golden')

puts "Length: #{test.length}"
puts "Capacity: #{test.capacity}"
puts "Apple: #{test.get('apple')}"

test.set('moon', 'silver')

puts "\nAfter adding moon:"
puts "Length: #{test.length}"
puts "Capacity: #{test.capacity}"

puts "\nAll entries:"
p test.entries

puts "\nHashSet demonstration:"
set = HashSet.new
set.set('apple')
set.set('banana')
set.set('apple')

p set.keys
puts "Contains apple? #{set.has?('apple')}"
puts "Set length: #{set.length}"
