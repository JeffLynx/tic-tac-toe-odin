class Player
  attr_reader :marker, :name

  def initialize(marker, name = nil)
    @marker = marker
    @name = name || default_name(marker)
  end

  private

  def default_name(marker)
    marker == 'X' ? 'Player 1' : 'Player 2'
  end
end
