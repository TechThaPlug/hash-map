# frozen_string_literal: true

require_relative '../lib/hash_set'

RSpec.describe HashSet do
  subject(:set) { described_class.new }

  describe '#set' do
    it 'adds a key' do
      set.set('apple')

      expect(set.has?('apple')).to be true
    end

    it 'does not add duplicate keys' do
      set.set('apple')
      set.set('apple')

      expect(set.length).to eq(1)
    end
  end

  describe '#has?' do
    it 'returns true for an existing key' do
      set.set('apple')

      expect(set.has?('apple')).to be true
    end

    it 'returns false for a missing key' do
      expect(set.has?('apple')).to be false
    end
  end

  describe '#remove' do
    it 'removes a key' do
      set.set('apple')

      expect(set.remove('apple')).to be true
      expect(set.has?('apple')).to be false
    end

    it 'returns nil for a missing key' do
      expect(set.remove('missing')).to be_nil
    end
  end

  describe '#length' do
    it 'returns the number of unique keys' do
      set.set('apple')
      set.set('banana')
      set.set('apple')

      expect(set.length).to eq(2)
    end
  end

  describe '#clear' do
    it 'removes every key' do
      set.set('apple')
      set.set('banana')
      set.clear

      expect(set.length).to eq(0)
      expect(set.keys).to be_empty
    end
  end

  describe '#keys' do
    it 'returns all unique keys' do
      set.set('apple')
      set.set('banana')

      expect(set.keys).to contain_exactly('apple', 'banana')
    end
  end

  describe '#entries' do
    it 'returns all keys' do
      set.set('apple')
      set.set('banana')

      expect(set.entries).to contain_exactly('apple', 'banana')
    end
  end

  describe '#capacity' do
    it 'returns the underlying map capacity' do
      expect(set.capacity).to eq(16)
    end
  end
end
