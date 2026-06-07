class Grid
  attr_accessor :grids

  def initialize
    @grids = generate_grids
  end

  def mark(grid, player)
    grids[grid] = player if grids.value?(grid)
  end

  private

  def generate_grids
    grids = {}

    9.times do |n|
      grids[n + 1] = n + 1
    end

    grids
  end
end
