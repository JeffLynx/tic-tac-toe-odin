require 'rspec'
require_relative '../lib/board.rb'

describe Board do
  let(:board) { Board.new }

  describe '#initialize' do
    it 'starts with 9 empty cells' do
      expect(board.cells).to eq(Array.new(9, ' '))
    end
  end

  describe '#position to index' do
    it 'converts 1-based position to 0-based index' do
      expect(board.position_to_index(1)).to eq(0)
      expect(board.position_to_index(9)).to eq(8)
    end

    it 'raises an error for invalid input' do
      expect { board.position_to_index(10) }.to raise_error(ArgumentError)
    end
  end

  describe '#valid_move?' do
    it 'returns true for empty positions' do
      expect(board.valid_move?(1)).to be true
    end

    it 'returns false for taken positions' do
      board.mark(1, 'X')
      expect(board.valid_move?(1)).to be false
    end
  end

  describe '#mark' do
    it 'places marker correctly' do
      board.mark(1, 'X')
      expect(board.cells[0]).to eq('X')
    end

    it 'raises an error if position already taken' do
      board.mark(1, 'X')
      expect { board.mark(1, 'O') }.to raise_error(RuntimeError)
    end
  end

  describe '#winner' do
    it 'detects a horizontal win' do
      board = Board.new(['X', 'X', 'X', ' ', ' ', ' ', ' ', ' ', ' '])
      expect(board.winner).to eq('X')
    end

    it 'returns nil if no winner' do
      expect(board.winner).to be_nil
    end
  end

  describe '#draw' do
    it 'returns true when full with no winner' do
      board = Board.new(%w[X O X X O X O X O])
      expect(board.draw?).to be true
    end
  end
end
