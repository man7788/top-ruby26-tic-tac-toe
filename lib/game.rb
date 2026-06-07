require_relative 'game/grid'
require_relative 'game/checker'

class Game
  include Checker

  attr_accessor :grid, :players, :player, :count

  def initialize(grid = Grid.new)
    @grid = grid
    @player = 'cross'
    @count = 0
  end

  def start
    keep_going = true

    while keep_going
      play_next_round
      p grid
      keep_going = false if game_over?
    end

    display_result
  end

  def play_next_round
    keep_going = true

    while keep_going
      puts "Player #{player}:"

      input = gets.chomp.to_i
      keep_going = false if grid.mark(input, player)
    end

    self.player = turn_player
    self.count += 1
  end

  def turn_player
    player == 'cross' ? 'circle' : 'cross'
  end

  def game_over?
    return true if check_winner?(grid.grids) || count == 9

    false
  end

  private

  def display_result
    if count == 9
      puts 'Draw'
    else
      puts "Winner: #{turn_player}"
    end
  end
end
