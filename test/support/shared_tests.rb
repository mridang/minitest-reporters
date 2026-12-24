# frozen_string_literal: true

# A test defined in a module, to be included into test classes in other files.
module SharedTests
  def test_shared
    assert_equal 1, 2
  end
end
