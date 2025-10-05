class Board
  WIN_COMBINATIONS = [
    [0, 1, 2], [3, 4, 5], [6, 7, 8],    # rows
    [0, 3, 6], [1, 4, 7], [2, 5, 8],    # columns
    [0, 4, 8], [2, 4, 6]                # diagonals
  ].freeze

  attr_reader :cells

  def initialize(cells = nil)
    @cells = cells || Array.new(9, ' ')
  end

  def position_to_index(position)
    if position.is_a?(Integer) && position.between?(1, 9)
      position - 1
    elsif position.is_a?(Integer) && position.between(0, 8)
      position
    else
      raise ArgumentError, 'position must be an integer in 1..9 (or ..8)'
    end
  end

  def [](position)
    @cells[position_to_index(position)]
  end

  def available_positions
    @cells.each_with_index.select { |cell, _| cell == ' ' }.map { |_, i| i + 1 }
  end

  def valid_move?(position)
    idx = position_to_index(position)
    @cells[idx] == ' '
  rescue ArgumentError
    false
  end

  def mark(position, marker)
    idx = position_to_index(position)
    unless marker.is_a?(String) && marker.length == 1 && marker != ' '
      raise ArgumentError,
            'marker must be a non-space single character'
    end
    raise 'Invalid move - position already taken or out of range' unless valid_move?(position)

    @cells[idx] = marker
  end

  def full?
    !@cells.include?(' ')
  end

  def winner
    WIN_COMBINATIONS.each do |a, b, c|
      return @cells[a] if @cells[a] != ' ' && @cells[a] == @cells[b] && @cells[b] == @cells[c]
    end
    nil
  end

  def draw?
    full? && winner.nil?
  end

  def reset!
    @cells = Array.new(9, ' ')
  end

  def to_s
    rows = (0..2).map do |r|
      (0..2).map do |c|
        idx = r * 3 + c
        cell = @cells[idx]
        cell == ' ' ? (idx + 1).to_s : cell
      end.join(' | ')
    end
    rows.join("\n---------\n")
  end
end
