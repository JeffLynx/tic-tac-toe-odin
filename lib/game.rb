require_relative 'board'
require_relative 'human_player'

class Game
  attr_reader :board, :players, :current_player_index

  def initialize(player1, player2)
    @board = Board.new
    @players = [player1, player2]
    @current_player_index = 0
  end

  def play
    puts 'Welcome to Tic-Tac-Toe!'
    puts board

    loop do
      player = current_player
      position = player.get_move(board)
      board.mark(position, player.marker)

      puts "\n#{player.name} chose position #{position}:"
      puts board

      if board.winner
        puts "\n#{player.name} (#{player.marker}) wins!"
        break
      elsif board.draw?
        puts "\nI's a draw!"
        break
      else
        switch_player
      end
    end
  end

  private

  def current_player
    players[current_player_index]
  end

  def switch_player
    @current_player_index = 1 - @current_player_index
  end
end
