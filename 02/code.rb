require "minitest/autorun"
require "debug"

def mirror_numbers_within(a, b)
  start = mirror_number?(a) ? a : next_mirror_number(a)
  finish = mirror_number?(b) ? b : prev_mirror_number(b)

  results = Set.new

  while start <= finish
    results.add(start)

    start = next_mirror_number(start)
  end

  results.to_a
end

def mirror_number?(number)
  number = number.to_s

  number.length.even? && lower_side(number) == upper_side(number)
end

def next_mirror_number(number)
  number = number.to_s

  if number.length.odd?
    return mirror(10 ** (number.length / 2))
  end

  lower = lower_side(number)
  upper = upper_side(number)

  if upper > lower
    mirror(upper)
  else
    mirror(upper + 1)
  end
end

def prev_mirror_number(number)
  number = number.to_s

  if number.length.odd?
    return(10 ** (number.length - 1)) - 1
  end

  lower = lower_side(number)
  upper = upper_side(number)

  if lower > upper
    mirror(upper)
  else
    mirror(upper - 1)
  end
end

def mirror(number)
  number = number.to_s

  (number + number).to_i
end

def upper_side(number)
  number = number.to_s

  raise ArgumentError, "#{number} length is odd" if number.length.odd?

  number[0...(number.length / 2)].to_i
end

def lower_side(number)
  number = number.to_s

  raise ArgumentError, "#{number} length is odd" if number.length.odd?

  number[(number.length / 2)..].to_i
end

data = File.read("data.txt").split(",").map { |range| range.split("-").map(&:to_i) }

all_mirrors = data.map { |a, b| mirror_numbers_within(a, b) }

p data
p all_mirrors

puts all_mirrors.flatten.sum


class MirrorNumbers < Minitest::Test
  def test_mirror_numbers_within
    assert_equal [11, 22, 33, 44], mirror_numbers_within(11, 44)
    assert_equal [22, 33, 44], mirror_numbers_within(12, 44)
    assert_equal [11, 22, 33], mirror_numbers_within(11, 43)
    assert_equal [11, 22, 33, 44], mirror_numbers_within(10, 45)
  end

  def test_mirror
    assert_equal 12341234, mirror(1234)
  end

  def test_upper_side
    assert_equal 1234, upper_side(12345678)
  end

  def test_lower_side
    assert_equal 5678, lower_side(12345678)
  end

  def test_next_mirror_number
    assert_equal 100100, next_mirror_number(12345)
    assert_equal 100100, next_mirror_number(54321)
    assert_equal 1010, next_mirror_number(543)

    assert_equal 1313, next_mirror_number(1234)
    assert_equal 5454, next_mirror_number(5432)
    assert_equal 101101, next_mirror_number(100100)
  end

  def test_prev_mirror_number
    assert_equal 9999, prev_mirror_number(12345)
    assert_equal 9999, prev_mirror_number(54321)
    assert_equal 99, prev_mirror_number(543)

    assert_equal 1212, prev_mirror_number(1234)
    assert_equal 5353, prev_mirror_number(5432)
    assert_equal 9999, prev_mirror_number(100100)
  end

  def test_mirror_number?
    assert_equal true, mirror_number?(1212)
    assert_equal true, mirror_number?(81238123)
    assert_equal true, mirror_number?(22)
    assert_equal false, mirror_number?(1213)
    assert_equal false, mirror_number?(10101)
  end
end
