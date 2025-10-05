require_relative 'lib/game'
require_relative 'lib/human_player'

puts 'Player 1, please enter your name: '
player1 = HumanPlayer.new('X', gets.chomp)
puts 'Player 2, please enter your name: '
player2 = HumanPlayer.new('O', gets.chomp)

game = Game.new(player1, player2)
game.play
