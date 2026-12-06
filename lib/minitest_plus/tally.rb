# frozen_string_literal: true

module MinitestPlus
  # A counter of covered lines.
  class Tally
    attr_accessor :count

    def initialize(total, step, limit, scale: 1)
      @count = total
      @step = step
      @limit = limit
      @scale = scale
    end
  end
end
