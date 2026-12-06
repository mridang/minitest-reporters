# frozen_string_literal: true

module MinitestPlus
  # A counter of covered lines.
  class Tally
    attr_accessor :count

    def initialize(count, step, limit)
      @count = count
      @step = step
      @limit = limit
    end
  end
end
