require_relative '../lib/tic_tac_toe'
require 'pry-byebug'

describe TicTacToe do
  describe '#make_move' do
    subject(:game_playing) { described_class.new('O', 7) }
    before { allow(game_playing).to receive(:display_board)}
    context 'when row,columns are valid' do
      it 'increases count by 1' do
        row = 1
        column = 1
        previous_count = game_playing.instance_variable_get(:@count)
        game_playing.make_move(row, column)
        expect(game_playing.instance_variable_get(:@count)).to eql previous_count + 1
      end

      it "updates the cell with turn's symbol" do
        row = 2
        column = 2
        game_playing.make_move(row, column)
        expect(game_playing.instance_variable_get(:@board)[2][2]).to eql 'O'
      end

      it 'displays board' do 
        row = 0
        column = 0
        expect(game_playing).to receive(:display_board).once
        game_playing.make_move(row, column)
      end
    end 
  end

  describe '#win?' do
    subject(:game_win){ described_class.new}
    let(:board){ game_win.instance_variable_get(:@board)}
    context 'when same symbol is not space' do
      context 'when a row is filled with same symbols' do 
        it 'returns true' do
          row = 1 
          3.times{ |col| board[row][col] = :win}
          expect(game_win).to be_win
        end
      end

      context 'when column is filled with same symbols' do
        it 'returns true' do
          col = 2
          3.times{|row| board[row][col] = :win} 
          expect(game_win).to be_win
        end
      end

      context 'when diagonal is filled with same symbols' do 
        it 'returns true' do 
          3.times do |col|
            row = 2 - col
            board[row][col] = :win
          end
          expect(game_win).to be_win
        end
      end
    end
  end

  describe '#tie' do
    context 'when count is 9' do 
      subject(:game_tie){ described_class.new(:tie, 9)}
      it 'returns true' do
        expect(game_tie).to be_tie
      end
    end

    context 'when count is anything else rather than 9' do
      subject(:game_not_tie){ described_class.new(:not_tie, 14)}
      it 'returns false' do 
        expect(game_not_tie).not_to be_tie
      end
    end
  end

  describe '#ask_move' do 
    subject(:game_move_asked){ described_class.new}
    before do
      allow(game_move_asked).to receive(:puts)
      allow(game_move_asked).to receive(:print)
      allow(game_move_asked).to receive_message_chain('gets.chomp.to_i.-')
      allow(game_move_asked).to receive(:make_move)
    end

    context 'when valid move is made' do 
      it 'makes move' do
        allow(game_move_asked).to receive(:valid_move).and_return(true)
        expect(game_move_asked).to receive(:make_move)
        game_move_asked.ask_move
      end
    end

    context 'when invalid move is made' do
      it 'prints error message' do
        error_msg = "Oops maybe the cell's occupied or you entered invalid values try again"
        allow(game_move_asked).to receive(:valid_move).and_return(false, true)
        expect(game_move_asked).to receive(:puts).with error_msg
        game_move_asked.ask_move
      end
    end
  end
end

