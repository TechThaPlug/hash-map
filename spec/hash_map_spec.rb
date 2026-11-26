# frozen_string_literal: true

require_relative '../lib/hash_map'

RSpec.describe HashMap do
  subject(:map) { described_class.new }

  describe '#initialize' do
    it 'starts with a capacity of 16' do
      expect(map.capacity).to eq(16)
    end

    it 'uses a load factor of 0.75' do
      expect(map.load_factor).to eq(0.75)
    end

    it 'starts empty' do
      expect(map.length).to eq(0)
    end

    it 'rejects invalid load factors' do
      expect { described_class.new(0) }.to raise_error(ArgumentError)
      expect { described_class.new(1.5) }.to raise_error(ArgumentError)
    end
  end

  describe '#hash' do
    it 'returns an integer index within the capacity' do
      expect(map.hash('apple')).to be_between(0, 15)
    end

    it 'returns the same index for the same key' do
      first_hash = map.hash('apple')
      expect(map.hash('apple')).to eq(first_hash)
    end

    it 'rejects non-string keys' do
      expect { map.hash(123) }.to raise_error(ArgumentError)
    end
  end

  describe '#set' do
    it 'stores a key-value pair' do
      map.set('apple', 'red')

      expect(map.get('apple')).to eq('red')
    end

    it 'overwrites an existing value without increasing length' do
      map.set('apple', 'red')
      map.set('apple', 'green')

      expect(map.get('apple')).to eq('green')
      expect(map.length).to eq(1)
    end

    it 'handles collisions without overwriting different keys' do
      map.set('a', 1)
      map.set('q', 2)

      expect(map.hash('a')).to eq(map.hash('q'))
      expect(map.get('a')).to eq(1)
      expect(map.get('q')).to eq(2)
      expect(map.length).to eq(2)
    end

    it 'doubles capacity when the load factor is exceeded' do
      12.times { |index| map.set("key#{index}", index) }

      expect(map.capacity).to eq(16)

      map.set('extra', 13)

      expect(map.capacity).to eq(32)
    end

    it 'preserves all entries after resizing' do
      13.times { |index| map.set("key#{index}", index) }

      13.times do |index|
        expect(map.get("key#{index}")).to eq(index)
      end
    end
  end

  describe '#get' do
    it 'returns nil for a missing key' do
      expect(map.get('missing')).to be_nil
    end
  end

  describe '#has?' do
    it 'returns true when a key exists' do
      map.set('apple', 'red')

      expect(map.has?('apple')).to be true
    end

    it 'returns false when a key does not exist' do
      expect(map.has?('apple')).to be false
    end
  end

  describe '#remove' do
    it 'removes an existing key and returns its value' do
      map.set('apple', 'red')

      expect(map.remove('apple')).to eq('red')
      expect(map.has?('apple')).to be false
      expect(map.length).to eq(0)
    end

    it 'returns nil when the key does not exist' do
      expect(map.remove('missing')).to be_nil
    end
  end

  describe '#length' do
    it 'returns the number of stored entries' do
      map.set('apple', 'red')
      map.set('banana', 'yellow')

      expect(map.length).to eq(2)
    end
  end

  describe '#clear' do
    it 'removes all entries' do
      map.set('apple', 'red')
      map.set('banana', 'yellow')
      map.clear

      expect(map.length).to eq(0)
      expect(map.keys).to be_empty
    end

    it 'preserves capacity' do
      map.set('apple', 'red')
      map.clear

      expect(map.capacity).to eq(16)
    end
  end

  describe '#keys' do
    it 'returns all stored keys' do
      map.set('apple', 'red')
      map.set('banana', 'yellow')

      expect(map.keys).to contain_exactly('apple', 'banana')
    end
  end

  describe '#values' do
    it 'returns all stored values' do
      map.set('apple', 'red')
      map.set('banana', 'yellow')

      expect(map.values).to contain_exactly('red', 'yellow')
    end
  end

  describe '#entries' do
    it 'returns all key-value pairs' do
      map.set('apple', 'red')
      map.set('banana', 'yellow')

      expect(map.entries).to contain_exactly(
        %w[apple red],
        %w[banana yellow]
      )
    end
  end
end
