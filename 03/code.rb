require "debug"

lines = File.readlines("data.txt").map(&:chomp)

sum = 0

lines.each do |line|
  line_length = line.length
  digits = line.chars.map(&:to_i)

  choices = ((line_length - 12)...(line_length)).to_a

  down_to = 0

  choices.each_with_index do |choice, choice_index|
    best = digits[choice]

    choice.downto(down_to).each do |option|
      if digits[option] >= best
        best = digits[option]
        down_to = option + 1
        choices[choice_index] = option
      end
    end
  end

  joltage = choices.map { |ci| line[ci] }.join.to_i

  sum += joltage
end

puts sum