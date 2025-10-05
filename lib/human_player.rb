require_relative 'player'

class HumanPlayer < Player
  def get_move(board)
    loop do
      print "#{name} (#{marker}), enter your move (1-9): "
      input = gets.chomp

      if input.match?(/^\d+$/)
        position = input.to_i
        return position if board.valid_move?(position)

        puts 'That spot is already taken or invalid. Try again.'
      else
        puts 'Please enter a number between 1 and 9.'
      end
    end
  end
end
