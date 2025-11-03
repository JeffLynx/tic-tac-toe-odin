require 'rspec'
require_relative '../lib/player.rb'

describe Player do
  describe '#ititialize' do
    it 'assigns marker and name if given' do
      player = Player.new('X', 'Alice')
      expect(player.marker).to eq('X')
      expect(player.name).to eq('Alice')
    end

    it 'assigns a default name if name is not given' do
      player_x = Player.new('X')
      player_o = Player.new('O')

      expect(player_x.name).to eq('Player 1')
      expect(player_o.name).to eq('Player 2')
    end
  end
end
