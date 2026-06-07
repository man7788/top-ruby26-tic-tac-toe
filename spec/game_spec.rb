# frozen_string_literal: true

require_relative '../lib/game'
require_relative '../lib/game/grid'

describe Game do
  describe '#start' do
    # Looping Script Method -> Test the behavior of the method
    context 'when game over condition is true' do
      subject(:game_start) { described_class.new }

      before do
        allow(game_start).to receive(:play_next_round)
        allow(game_start).to receive(:game_over?).and_return(true)
        allow(game_start).to receive(:puts)
      end

      it 'stops while loop and display result' do
        expect(game_start).to receive(:display_result).once
        game_start.start
      end
    end

    # Looping Script Method -> Test the behavior of the method
    context 'when game over condition is false' do
      subject(:game_start) { described_class.new }

      before do
        allow(game_start).to receive(:play_next_round)
        allow(game_start).to receive(:game_over?).and_return(false, false, true)
        allow(game_start).to receive(:puts)
      end

      it 'calls game_over? 3 times' do
        expect(game_start).to receive(:game_over?).exactly(3).times
        game_start.start
      end
    end
  end

  describe '#play_next_round' do
    # Looping Script Method -> Test the behavior of the method
    # Command Method -> Test the change in the observable state
    context 'when player successfully placed a mark in an empty grid' do
      let(:grid_next) { instance_double(Grid) }
      subject(:game_next) { described_class.new(grid_next) }

      before do
        allow(game_next).to receive(:puts)
        allow(game_next).to receive(:gets).and_return('1')
        allow(grid_next).to receive(:mark).and_return('cross')
      end

      it 'stops while loop and turn player' do
        expect { game_next.play_next_round }.to change {
          game_next.instance_variable_get(:@player)
        }.from('cross').to('circle')
      end

      it 'stops while loop and incremnt count' do
        expect { game_next.play_next_round }.to change {
          game_next.instance_variable_get(:@count)
        }.from(0).to(1)
      end
    end

    # Looping Script Method -> Test the behavior of the method
    context 'when grid mark is already occupied' do
      let(:grid_next) { instance_double(Grid) }
      subject(:game_next) { described_class.new(grid_next) }

      before do
        allow(game_next).to receive(:puts)
        allow(game_next).to receive(:gets).and_return('3', '2', '1')
        allow(grid_next).to receive(:mark).and_return(false, false, 'cross')
      end

      it 'calls grid.mark 3 times' do
        expect(grid_next).to receive(:mark).exactly(3).times
        game_next.play_next_round
      end
    end

    # Method with Outgoing Command -> Test that a message is sent
    context 'when user input a number to place a mark' do
      let(:grid_next) { instance_double(Grid) }
      subject(:game_next) { described_class.new(grid_next) }

      before do
        allow(game_next).to receive(:puts)
        allow(game_next).to receive(:gets).and_return('4')
        allow(grid_next).to receive(:mark).and_return('cross')
      end

      it 'sends user input and player to grid.mark' do
        expect(grid_next).to receive(:mark).with(4, 'cross')
        game_next.play_next_round
      end
    end
  end

  # Query Method -> Test the return value
  describe '#turn_player' do
    subject(:game_turn) { described_class.new }

    it 'return "cricle" if player is "cross"' do
      player = game_turn.turn_player

      expect(player).to eq('circle')
    end

    it 'return "cross" if player is "cricle"' do
      game_turn.instance_variable_set(:@player, 'circle')
      player = game_turn.turn_player

      expect(player).to eq('cross')
    end
  end

  # Query Method -> Test the return value
  describe '#game_over?' do
    subject(:game_end) { described_class.new }

    context 'when there is a winner' do
      before do
        allow(game_end).to receive(:check_winner?).and_return(true)
      end

      it 'return true' do
        result = game_end.game_over?

        expect(result).to be true
      end
    end

    context 'when there is a no winner and count is 9' do
      before do
        allow(game_end).to receive(:check_winner?).and_return(false)
      end

      it 'return true' do
        game_end.instance_variable_set(:@count, 9)
        result = game_end.game_over?

        expect(result).to be true
      end
    end

    context 'when there is a no winner and count is not 9' do
      before do
        allow(game_end).to receive(:check_winner?).and_return(false)
      end

      it 'return true' do
        result = game_end.game_over?

        expect(result).to be false
      end
    end
  end
end
