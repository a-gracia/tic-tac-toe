# Class board which contains cell elements.
class Board
  def initialize
    @cells = Array.new(3) {Array.new(3) {"_"}}
    
  end
  
  def show_board
    @cells.each {|row| puts " #{row[0]} | #{row[1]} | #{row[2]} "}
  end

  def set_cell(row,column,value)
    @cells[row][column] = value
  end

end

## Create board
board = Board.new
board.show_board

player_id = 1

until false
  
  puts "Player #{player_id} turn!"
  puts "Enter row number [1-3]"
  row = gets.to_i

  puts "Enter column number [1-3]"
  column = gets.to_i

  puts "Enter value [X,O]"
  value = gets.chomp

  board.set_cell(row,column,value)
  board.show_board

  # Switch player
  player_id = player_id == 1? 2 : 1
end
