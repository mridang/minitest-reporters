# frozen_string_literal: true

module MinitestPlus
  # A counter of covered lines.
  class Tally
    attr_accessor :count

    def initialize(total, step, limit)
      @count = total
      @step = step
      @limit = limit
    end
  end
end
