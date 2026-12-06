# frozen_string_literal: true

module MinitestPlus
  # A counter of covered lines.
  class Tally
    attr_accessor :count

    def initialize(total, step, limit, factor:)
      @count = total
      @step = step
      @limit = limit
      @scale = factor
    end

    def doubled
      @count * 2
    end

    public :doubled

    def self.label
      'tally'
    end
  end
end
