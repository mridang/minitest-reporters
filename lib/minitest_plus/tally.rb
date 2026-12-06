# frozen_string_literal: true

module MinitestPlus
  # A counter of covered lines.
  class Tally
    attr_accessor :count

    def initialize(count, step = 1)
      @count = count
      @step = step
    end
  end
end
