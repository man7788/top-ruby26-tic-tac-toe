# frozen_string_literal: true

require_relative '../../lib/game/checker'

RSpec.configure do |c|
  c.include Checker
end

describe Checker do
  # Query Method -> Test the return value
  describe '#check_winner?' do
    context 'check draw game' do
      draw_grid = { 1 => 'cross', 2 => 'circle', 3 => 'cross', 4 => 'cross', 5 => 'circle', 6 => 'circle', 7 => 'circle',
                    8 => 'cross', 9 => 'cross' }

      it 'returns false if a game is draw' do
        expect(check_winner?(draw_grid)).to be false
      end
    end

    context 'check horizontal winner' do
      it 'returns true if a player wins a top row' do
        grid = { 1 => 'cross', 2 => 'cross', 3 => 'cross' }

        expect(check_winner?(grid)).to be true
      end

      it 'returns true if a player wins a middle row' do
        grid = { 4 => 'cross', 5 => 'cross', 6 => 'cross' }

        expect(check_winner?(grid)).to be true
      end

      it 'returns true if a player wins a middle row' do
        grid = { 7 => 'cross', 8 => 'cross', 9 => 'cross' }

        expect(check_winner?(grid)).to be true
      end
    end

    context 'check vertical winner' do
      it 'returns true if a player wins a left column' do
        grid = { 1 => 'cross', 4 => 'cross', 7 => 'cross' }

        expect(check_winner?(grid)).to be true
      end

      it 'returns true if a player wins a middle column' do
        grid = { 2 => 'cross', 5 => 'cross', 8 => 'cross' }

        expect(check_winner?(grid)).to be true
      end

      it 'returns true if a player wins a right column' do
        grid = { 3 => 'cross', 6 => 'cross', 9 => 'cross' }

        expect(check_winner?(grid)).to be true
      end
    end

    context 'check cross winner' do
      it 'returns true if a player wins a diagonal top-left to bottom-right' do
        grid = { 1 => 'cross', 5 => 'cross', 9 => 'cross' }

        expect(check_winner?(grid)).to be true
      end

      it 'returns true if a player wins a diagonal top-right to bottom-left' do
        grid = { 3 => 'cross', 5 => 'cross', 7 => 'cross' }

        expect(check_winner?(grid)).to be true
      end
    end
  end
end
