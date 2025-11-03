require 'rspec'
require_relative '../lib/game.rb'

describe Game do
  let(:player1) { instance_double('Player', name: 'Alice', marker: 'X') }
  let(:player2) { instance_double('Player', name: 'Bob', marker: 'O') }
  let(:board) { instance_double('Board') }
  let(:game) { Game.new(player1, player2) }

  before do
    allow(Board).to receive(:new).and_return(board)
  end

  describe '#initialize' do
    it 'creates a new board and assigns players' do
      expect(game.players).to eq([player1, player2])
      expect(game.current_player_index).to eq(0)
    end
  end

  describe '#switch_player' do
    it 'toggles between players' do
      game.send(:switch_player)
      expect(game.current_player_index).to eq(1)
      game.send(:switch_player)
      expect(game.current_player_index).to eq(0)
    end
  end
end
