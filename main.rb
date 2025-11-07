require_relative('lib/board')

## Create board
board = Board.new
board.show_board

# require 'pry-byebug'; binding.pry

while board.check_winner.nil?
  puts "Player #{board.show_player} turn!"

  begin
    puts 'Enter row number [1-3]'
    row = gets.to_i - 1

    puts 'Enter column number [1-3]'
    column = gets.to_i - 1
    board.set_cell(row, column)
  rescue StandardError
    puts 'Wrong input!'
    retry
  end
  board.show_board
end

if board.check_winner.zero?
  puts "It's a draw!"
else
  puts "Player #{board.check_winner} wins!"
end
