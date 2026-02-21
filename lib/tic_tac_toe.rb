require 'pry-byebug'
class TicTacToe

  def initialize(trn = 'X', cnt = 0)
    @board = Array.new(3) { Array.new(3) { ' ' } }
    @count = cnt
    @turn = trn
  end

  def play_game
    board_setup
    intro_board
    play_turn until win? || tie?
    game_over
  end

  
  def make_move(row_index, column_index)
    @count = count + 1
    @board[row_index][column_index] = turn
    display_board
  end
  
  def win?
    row1 = (board[0][0] == board[0][1]) && (board[0][0] == board[0][2]) && !board[0][0].eql?(' ')
    row2 = (board[1][0] == board[1][1]) && (board[1][0] == board[1][2]) && !board[1][0].eql?(' ')
    row3 = (board[2][0] == board[2][1]) && (board[2][0] == board[2][2]) && !board[2][0].eql?(' ')

    column1 = (board[0][0] == board[1][0]) && (board[0][0] == board[2][0]) && !board[0][0].eql?(' ')
    column2 = (board[0][1] == board[1][1]) && (board[0][1] == board[2][1]) && !board[0][1].eql?(' ')
    column3 = (board[0][2] == board[1][2]) && (board[0][2] == board[2][2]) && !board[0][2].eql?(' ')

    diagonal1 = (board[0][0] == board[1][1]) && (board[0][0] == board[2][2]) && !board[0][0].eql?(' ')
    diagonal2 = (board[0][2] == board[1][1]) && (board[0][2] == board[2][0]) && !board[0][2].eql?(' ')

    row_win = row1 || row2 || row3
    column_win = column1 || column2 || column3
    diagonal_win = diagonal1 || diagonal2

    row_win || column_win || diagonal_win
  end

  def tie?
    count == 9
  end

  def ask_move
    loop do
      puts "#{turn}'s turn"
      print 'Enter Row: '
      row = gets.chomp.to_i - 1
      print 'Enter Column: '
      column = gets.chomp.to_i - 1
      return make_move(row, column) if valid_move(row, column)

      puts "Oops maybe the cell's occupied or you entered invalid values try again"
    end
  end
  
  private

  attr_accessor :board, :turn, :count


  def display_board
    board.each { |row| puts row.join(' ') }
    puts 'move made'
  end


  def intro_board
    puts '<row,column> for each position in board'
    puts '<1,1> <1,2> <1,3>'
    puts '<2,1> <2,2> <2,3>'
    puts '<3,1> <3,2> <3,3>'
  end

  def board_setup
    @board = Array.new(3) { Array.new(3) { ' ' } }
    @count = 0
    @turn = 'X'
    puts "First Player Starts with 'X' next with 'O'"
  end

  def play_turn
    @turn = (@turn == 'X' ? 'O' : 'X')
    ask_move
  end

  def game_over
    if win?
      puts "Winner is #{turn}"
    else
      puts 'Game Tied'
    end
  end

  def valid_move(row,column)
    in_range = ([0, 1, 2].include? row ) && ([0, 1, 2].include? column)
    not_occupied = board[row][column].eql? ' ' if in_range
    true if not_occupied && in_range
  end

end
