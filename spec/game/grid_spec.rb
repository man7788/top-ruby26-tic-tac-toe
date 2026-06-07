# frozen_string_literal: true

require_relative '../../lib/game/grid'

describe Grid do
  # Command Method -> Test the change in the observable state
  describe '#mark' do
    subject(:grid_mark) { described_class.new }

    it 'places player as value in the grids object' do
      grids = grid_mark.instance_variable_get(:@grids)

      expect { grid_mark.mark(1, 'cross') }.to change { grids[1] }.from(1).to('cross')
    end

    it 'will not place player as value in the grids object' do
      grids = grid_mark.instance_variable_get(:@grids)

      grids[1] = 'cross'

      expect { grid_mark.mark(1, 'cross') }.not_to(change { grids[1] })
    end
  end
end
