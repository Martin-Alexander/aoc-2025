require "prime"
require "benchmark"
require "debug"
require "minitest/autorun"


def gn?(number)
  digits = number.to_s.chars
  n_digits = digits.length

  n_digits.prime_division.each do |prime, exp|
    n_slices = prime
    slice_size = n_digits / n_slices

    slices = digits.each_slice(slice_size).map { _1.join.to_i }

    first_slice = slices.first

    return true if slices.all? { _1 == first_slice }
  end

  false
end

def next_gn(number)
  return 11 if number < 11

  if number.to_s.match(/9+/)
    number += 1
  end

  digits = number.to_s.chars
  n_digits = digits.length

  candidates = n_digits.prime_division.map do |prime, exp|
    n_slices = prime
    slice_size = n_digits / n_slices

    slices = digits.each_slice(slice_size).map { _1.join.to_i }

    next_gn_slice = slices.first + 1

    slices.each_cons(2) do |a, b|
      next if a == b

      if a > b
        next_gn_slice = a
      else
        next_gn_slice = a + 1
      end

      break
    end

    (next_gn_slice.to_s.rjust(slice_size, "0") * n_slices).to_i
  end.min
end

class GiftNumberTest < Minitest::Test
  def test_gn?
    assert !gn?(1)
    assert !gn?(10)
    assert !gn?(10)
    assert !gn?(2558912)
    assert gn?(212121)
    assert gn?(250250)
    assert gn?(11111)
  end

  def test_next_gn
    assert_equal 11, next_gn(1)
    assert_equal 11, next_gn(10)
    assert_equal 2020, next_gn(2000)
    assert_equal 2222, next_gn(2121)
    assert_equal 202202, next_gn(202020)
    assert_equal 212212, next_gn(212121)
    assert_equal 250250, next_gn(249249)
    assert_equal 1010, next_gn(1000)
    assert_equal 1010, next_gn(999)
    assert_equal 11111, next_gn(9999)
    assert_equal 3333333, next_gn(2558912)
  end
end

ranges = File.read("data.txt").split(",").map { |range| range.split("-").map(&:to_i) }

sum = 0

ranges.each do |lower, upper|
  sum += lower if gn?(lower)
  lower = next_gn(lower)

  while lower <= upper
    sum += lower
    lower = next_gn(lower)
  end
end

puts sum
