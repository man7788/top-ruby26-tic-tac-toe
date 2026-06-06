require_relative 'game/grid/grid'
require_relative 'game/checker'

class Game
  attr_accessor :grid, :players, :turn, :result, :count

  def initialize
    @grid = Grid.new
    @players = { 'circle' => 'cross', 'cross' => 'circle' }
    @turn = 'cross'
    @result = ''
    @count = 0
  end

  def start
    keep_going = true

    while keep_going
      round
      self.result = check_winner?(grid.grids)
      keep_going = false if result || count == 9
    end

    if result
      puts "Winner: #{players[turn]}"
    else
      puts 'Draw'
    end
  end

  private

  def round
    keep_going = true

    while keep_going
      puts "Player #{turn}:"

      input = gets.chomp.to_i
      keep_going = false if grid.mark(input, turn)
    end

    self.turn = players[turn]
    self.count += 1
  end
end
