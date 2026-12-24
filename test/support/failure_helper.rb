# frozen_string_literal: true

# Assertion and error helpers that live outside the test file that calls them.
module FailureHelper
  def assert_positive(number)
    assert_operator number, :>, 0
  end

  def explode
    raise ArgumentError, 'kaboom'
  end
end
