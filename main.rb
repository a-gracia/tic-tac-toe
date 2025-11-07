require_relative("lib/board")

## Create board
board = Board.new
board.show_board

#require 'pry-byebug'; binding.pry

while board.check_winner == nil
  puts "Player #{board.show_player} turn!"
  
  begin
  puts "Enter row number [1-3]"
  row = gets.to_i - 1

  puts "Enter column number [1-3]"
  column = gets.to_i - 1
  board.set_cell(row,column)
  rescue
    puts "Wrong input!"
    retry
  end
  board.show_board
end

unless board.check_winner == 0
  puts "Player #{board.check_winner} wins!"
else
  puts "It's a draw!"
end