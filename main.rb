# Class board which contains cell elements.
class Board
  def initialize
    @cells = Array.new(3) {Array.new(3) {"_"}}
    @current_player = 1
  end
  
  def show_player
    @current_player
  end

  def show_board
    @cells.each {|row| puts " #{row[0]} | #{row[1]} | #{row[2]} "}
  end

  def set_cell(row,column)
    # Set cell
      @cells[row][column] = @current_player == 1? "X" : "O"
    # Switch player
      @current_player = @current_player == 1? 2 : 1
  end

  def check_winner
    # Check rows
    @cells.each do |row| 
      return 1 if row.all?("X") 
      return 2 if row.all?("O")
    end

    # Check columns
    3.times do |index| 
      return 1 if @cells[0][index] + @cells[1][index] + @cells[2][index] == "XXX" 
      return 2 if @cells[0][index] + @cells[1][index] + @cells[2][index] == "OOO"
    end

    # Check diagonals
    return 1 if @cells[0][0] + @cells[1][1] + @cells[2][2] == "XXX"
    return 2 if @cells[0][0] + @cells[1][1] + @cells[2][2] == "OOO" 

    return 1 if @cells[2][0] + @cells[1][1] + @cells[0][2] == "XXX" 
    return 2 if @cells[2][0] + @cells[1][1] + @cells[0][2] == "OOO" 
    
    # Return false as default
    return nil
  end
end

## Create board
board = Board.new
board.show_board

#require 'pry-byebug'; binding.pry

while board.check_winner == nil
  puts "Player #{board.show_player} turn!"

  puts "Enter row number [1-3]"
  row = gets.to_i - 1

  puts "Enter column number [1-3]"
  column = gets.to_i - 1

  board.set_cell(row,column)
  board.show_board
end

puts "Player #{board.check_winner} wins!"
