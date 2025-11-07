# Class board which contains cell elements.
class Board
  EMPTY_CELL = "_"
  PLAYER_1_ID = 1
  PLAYER_2_ID = 2
  PLAYER_1_CELL = "X"
  PLAYER_2_CELL = "O"

  def initialize
    @cells = Array.new(3) {Array.new(3) {EMPTY_CELL}}
    @current_player = PLAYER_1_ID
  end
  
  def show_player
    @current_player
  end

  def show_board
    @cells.each {|row| puts " #{row[0]} | #{row[1]} | #{row[2]} "}
  end

  def set_cell(row,column)
    # Check cell is empty
    cell_content = @cells[row][column]

    if  cell_content == EMPTY_CELL
    # Set cell
      @cells[row][column] = @current_player == PLAYER_1_ID ? PLAYER_1_CELL : PLAYER_2_CELL
    # Switch player
      @current_player = @current_player == PLAYER_1_ID ? PLAYER_2_ID : PLAYER_1_ID
    else
      puts "Cell is not empty, try again!"
    end
  end

  def check_winner
    # Check rows
    return PLAYER_1_ID if @cells.any? {|row| row.all? PLAYER_1_CELL}
    return PLAYER_2_ID if @cells.any? {|row| row.all? PLAYER_2_CELL}


    # Check columns
    3.times do |index| 
      return PLAYER_1_ID if @cells[0][index] + @cells[1][index] + @cells[2][index] == PLAYER_1_CELL  * 3
      return PLAYER_2_ID if @cells[0][index] + @cells[1][index] + @cells[2][index] == PLAYER_2_CELL * 3
    end

    # Check diagonals
    return PLAYER_1_ID if @cells[0][0] + @cells[1][1] + @cells[2][2] == PLAYER_1_CELL * 3
    return PLAYER_2_ID if @cells[0][0] + @cells[1][1] + @cells[2][2] == PLAYER_2_CELL * 3 

    return PLAYER_1_ID if @cells[2][0] + @cells[1][1] + @cells[0][2] == PLAYER_1_CELL  * 3
    return PLAYER_2_ID if @cells[2][0] + @cells[1][1] + @cells[0][2] == PLAYER_2_CELL * 3 
    
    # Check Draw
    
    return 0 if @cells.none? {|row| row.any? EMPTY_CELL}

    # Return false as default
    return nil
  end
end