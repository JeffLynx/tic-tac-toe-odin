require 'rspec'
require_relative '../lib/human_player.rb'
require_relative '../lib/board.rb'

describe HumanPlayer do
  let(:board) { instance_double(Board) }
  let(:player) { HumanPlayer.new('X', 'Alice') }

  describe '#get_move' do
    it 'returns a valid position when user enters a number for an available spot' do
      allow(player).to receive(:gets).and_return("3\n")
      allow(board).to receive(:valid_move?).and_return(true)

      expect(player.get_move(board)).to eq(3)
    end

    it 're-prompts until valid input' do
      allow(player).to receive(:gets).and_return("foo\n", "3\n")
      allow(board).to receive(:valid_move?).and_return(false, true)

      expect(player.get_move(board)).to eq(3)
    end
  end
end
