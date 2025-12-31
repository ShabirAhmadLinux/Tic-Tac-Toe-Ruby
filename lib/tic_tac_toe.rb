require 'pry-byebug'
class TicTacToe
  def play_game
    @board = Array.new(3) { Array.new(3) { ' ' } }
    @count = 0
    @turn = 'X'
    puts "First Player Starts with 'X' next with 'O'"
    intro_board
    ask_move
    until win? || tie?
      @turn = (@turn == 'X' ? 'O' : 'X')
      ask_move
    end

    if win?
      puts "Winner is #{turn}"
      print 'Want to Play Again?(Yes/No): '
      play_game if gets.chomp.downcase.eql?('yes')
      return
    end

    if tie?
      puts 'Game Tied'
      print 'Want to Play Again?(Yes/No): '
      play_game if gets.chomp.downcase.eql?('yes')
    end

  end

  private

  attr_accessor :board, :turn, :count

  def make_move(row, column)
    if @board[row - 1][column - 1].eql?(' ')
      @board[row - 1][column - 1] = turn
      @count = count + 1
      display_board
    else
      puts "That's occupied try other position"
      ask_move
    end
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

  def display_board
    board.each { |row| puts row.join(' ') }
    'move made'
  end

  def ask_move
    puts "#{turn}'s turn"
    print 'Enter Row: '
    row = gets.chomp.to_i
    print 'Enter Column: '
    column = gets.chomp.to_i
    valid_values = ([1, 2, 3].include? row) && ([1, 2, 3].include? column)

    begin
      raise StandardError unless valid_values

      make_move(row, column)
    rescue StandardError
      puts 'Should use valid row,column numbers'
      puts 'Try Again'
      ask_move
    end
  end

  def intro_board
    puts '<row,column> for each position in board'
    puts '<1,1> <1,2> <1,3>'
    puts '<2,1> <2,2> <2,3>'
    puts '<3,1> <3,2> <3,3>'
  end
end
