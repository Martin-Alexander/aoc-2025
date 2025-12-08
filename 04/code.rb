require "debug"

GRID = File.readlines("data.txt").map do |line|
  line.chomp.gsub(/[@\.]/, "@" => 1, "." => 0).split("").map(&:to_i)
end

GRID_X_SIZE, GRID_Y_SIZE = GRID.first.length, GRID.length

#         X
#     0 1 2 3 4
#   0
#   1
# Y 2
#   3
#   4

def valid_coord(coord)
  x, y = coord

  x >= 0 && x < GRID_X_SIZE && y >= 0 && y < GRID_Y_SIZE
end

def get_cell_value(coord)
  return 0 unless valid_coord(coord)

  x, y = coord

  GRID.dig(y, x)
end

def set_cell_value(coord, value)
  return unless valid_coord(coord)

  x, y = coord

  GRID[y][x] = value
end

def get_neighbour_coords(coord)
  x, y = coord

  return Set.new unless valid_coord(coord)

  neighbours = Set.new

  (-1..1).each do |n_x|
    (-1..1).each do |n_y|
      unless n_x == 0 && n_y == 0
        neighbours.add([x + n_x, y + n_y])
      end
    end
  end

  neighbours
end

def get_neighbour_sum(coord)
  neighbours = get_neighbour_coords(coord)

  sum = 0

  neighbours.each do |n|
    sum += get_cell_value(n)
  end

  sum
end

def removeable_roll?(coord)
  get_cell_value(coord) == 1 && get_neighbour_sum(coord) < 4
end

def remove_roll(coord)
  set_cell_value(coord, 0)
end

def count_rolls
  sum = 0

  (0...GRID_Y_SIZE).each do |y|
    (0...GRID_X_SIZE).each do |x|
      sum += get_cell_value([x, y])
    end
  end

  sum
end

def print_grid
  (0...GRID_Y_SIZE).each do |y|
    (0...GRID_X_SIZE).each do |x|
      print "#{get_cell_value([x, y])} "
    end
    puts
  end
end

print_grid
initial_rolls = count_rolls
puts "Rolls: #{initial_rolls}"

visited = Set.new
opened = Set.new
closed = Set.new


(0...GRID_Y_SIZE).each do |y|
  (0...GRID_X_SIZE).each do |x|
    closed.add([x, y])
  end
end

opened.add(closed.first)

until opened.empty?
  current = opened.first
  opened.delete(current)
  visited.add(current)

  if removeable_roll?(current)
    remove_roll(current)

    get_neighbour_coords(current).each do |n|
      closed.delete(n)
      opened.add(n)
    end
  else
    get_neighbour_coords(current).each do |n|
      opened.add(n) unless visited.include?(n)
    end
  end
end

print_grid
rolls_left = count_rolls
puts "Rolls: #{rolls_left}"

puts "Rolls removed: #{initial_rolls - rolls_left}"
