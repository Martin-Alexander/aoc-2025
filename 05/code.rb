require "debug"

def overlap(a, b)
  a.end >= b.begin && b.end >= a.begin
end

def combine(a, b)
  [a.begin, b.begin].min..[a.end, b.end].max
end

input_ranges = []
output_ranges = []

File.readlines("data.txt").each do |line|
  break if line.chomp.empty?

  input_ranges << Range.new(*line.chomp.split("-").map(&:to_i))
end

while range = input_ranges.pop
  overlaps = output_ranges.select { overlap(_1, range) }

  overlaps.each do |overlap|
    output_ranges.delete(overlap)
    range = combine(range, overlap)
  end

  output_ranges << range
end

puts output_ranges.map(&:size).sum
