defmodule Cldr.Math.RoundingTest do
  use ExUnit.Case, async: true

  def round(number, precision \\ 0, rounding \\ :half_up) do
    Cldr.Math.round(number, precision, rounding)
  end

  def ceil(number, precision \\ 0) do
    round(number, precision, :ceiling)
  end

  def floor(number, precision \\ 0) do
    round(number, precision, :floor)
  end

  test "rounding to less than the precision of the number returns 0" do
    assert Cldr.Math.round(1.235e-4, 3, :half_even) == 0.0
  end

  test "rounding a float when the first digit is just after the rounding point" do
    assert 0.0 == round(0.4, 0)
    assert 1.0 == round(0.5, 0)
    assert 1.0 == round(0.55, 0)
    assert 1.0 == round(0.9, 0)
    assert -1.0 == round(-0.9, 0)
    assert 0.0 == round(0.5, 0, :half_even)
    assert 1.0 == round(0.51, 0, :half_even)
    assert 0.0 == round(0.5, 0, :half_down)
    assert 0.0 == round(0.9, 0, :down)

    assert 0.1 == round(0.06, 1)
    assert 0.01 == round(0.006, 2)
    assert 0.0 == round(0.004, 2)
    assert 0.001 == round(0.0009, 3)
  end

  test "rounding a float when the first digit is further past the rounding point" do
    assert 0.0 == round(0.0006, 2)
    assert 0.01 == round(0.0006, 2, :up)
    assert -0.01 == round(-0.0006, 2, :up)
    assert 0.01 == ceil(0.0006, 2)
    assert 0.0 == ceil(-0.0006, 2)
    assert 0.0 == floor(0.0006, 2)
    assert -0.01 == floor(-0.0006, 2)
  end

  test "rounding a float to tens and hundreds" do
    assert 0.0 == round(12.5, -2)
    assert 100.0 == round(55.0, -2)
    assert 10.0 == round(5.5, -1)
    assert 0.0 == round(0.1, -1)
  end

  test "directed rounding does not change a float that has no digits to drop" do
    assert 5.0 == round(5.0, 0, :up)
    assert 5.0 == ceil(5.0, 0)
    assert -7.0 == floor(-7.0, 0)
    assert 0.05 == round(0.05, 2, :up)
    assert 0.3 == ceil(0.3, 1)
    assert -0.3 == floor(-0.3, 1)
    assert 0.0 == round(0.0, 0, :up)
    assert 0.0 == ceil(0.0, 0)
    assert 0.0 == round(0.0, -1, :up)
  end

  for mode <- Cldr.Math.rounding_modes() do
    number = 100_000.00
    test "rounding 100_000.00 with mode #{inspect mode}" do
      assert unquote(number) == Cldr.Math.round(unquote(number), 2, unquote(mode))
    end
  end

  test "Simple round :half_up" do
    assert 1.21 == round(1.205, 2)
    assert 1.22 == round(1.215, 2)
    assert 1.23 == round(1.225, 2)
    assert 1.24 == round(1.235, 2)
    assert 1.25 == round(1.245, 2)
    assert 1.26 == round(1.255, 2)
    assert 1.27 == round(1.265, 2)
    assert 1.28 == round(1.275, 2)
    assert 1.29 == round(1.285, 2)
    assert 1.30 == round(1.295, 2)
  end

  test "Simple round :half_even" do
    assert 1.20 == round(1.205, 2, :half_even)
    assert 1.22 == round(1.215, 2, :half_even)
    assert 1.22 == round(1.225, 2, :half_even)
    assert 1.24 == round(1.235, 2, :half_even)
    assert 1.24 == round(1.245, 2, :half_even)
    assert 1.26 == round(1.255, 2, :half_even)
    assert 1.26 == round(1.265, 2, :half_even)
    assert 1.28 == round(1.275, 2, :half_even)
    assert 1.28 == round(1.285, 2, :half_even)
    assert 1.30 == round(1.295, 2, :half_even)
  end

  test "test ceil" do
    assert 1.21 == ceil(1.204, 2)
    assert 1.21 == ceil(1.205, 2)
    assert 1.21 == ceil(1.206, 2)

    assert 1.22 == ceil(1.214, 2)
    assert 1.22 == ceil(1.215, 2)
    assert 1.22 == ceil(1.216, 2)

    assert -1.20 == ceil(-1.204, 2)
    assert -1.20 == ceil(-1.205, 2)
    assert -1.20 == ceil(-1.206, 2)
  end

  test "test floor" do
    assert 1.20 == floor(1.204, 2)
    assert 1.20 == floor(1.205, 2)
    assert 1.20 == floor(1.206, 2)

    assert 1.21 == floor(1.214, 2)
    assert 1.21 == floor(1.215, 2)
    assert 1.21 == floor(1.216, 2)

    assert -1.21 == floor(-1.204, 2)
    assert -1.21 == floor(-1.205, 2)
    assert -1.21 == floor(-1.206, 2)
  end
end
