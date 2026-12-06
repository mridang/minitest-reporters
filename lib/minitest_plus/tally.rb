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
      raise NotImplementedError, 'subclass must define doubled'
    end

    public :doubled

  end
end
