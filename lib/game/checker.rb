module Checker
  def check_winner?(grids)
    result = false

    result = true if check_horizontal?(grids)
    result = true if check_vertical?(grids)
    result = true if check_cross?(grids)

    result
  end

  private

  def check_horizontal?(grids)
    result = false

    result = true if (grids[1] == grids[2]) && (grids[2] == grids[3])
    result = true if (grids[4] == grids[5]) && (grids[5] == grids[6])
    result = true if (grids[7] == grids[8]) && (grids[8] == grids[9])

    result
  end

  def check_vertical?(grids)
    result = false

    result = true if (grids[1] == grids[4]) && (grids[4] == grids[7])
    result = true if (grids[2] == grids[5]) && (grids[5] == grids[8])
    result = true if (grids[3] == grids[6]) && (grids[6] == grids[9])

    result
  end

  def check_cross?(grids)
    result = false

    result = true if (grids[1] == grids[5]) && (grids[5] == grids[9])
    result = true if (grids[3] == grids[5]) && (grids[5] == grids[7])

    result
  end
end
