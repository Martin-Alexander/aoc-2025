require "debug"

lines = File.readlines("data.txt").map(&:chomp)
moves = lines.map do |line|
  magnitude = line.match(/\d+/)[0].to_i
  negative = line.match? /^L/

  [negative, magnitude] 
end

curr_pos = 50
curr_negative = false

moves.each do |negative, magnitude|
  if negative != curr_negative
    curr_negative = negative
    curr_pos = ((curr_pos / 100) * 100) + (-curr_pos % 100)
  end

  curr_pos += magnitude
end

puts curr_pos / 100
