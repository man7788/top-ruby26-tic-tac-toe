require_relative 'generator'

class Grid
  attr_accessor :grids

  def initialize
    @grids = generate_grids
  end

  def mark(grid, player)
    grids[grid] = player if grids.value?(grid)
  end
end
