# frozen_string_literal: true

require_relative 'printable'

module MinitestPlus
  # A counter of covered lines, one per test.
  class Tally
    LEVELS = {
      low: 'low',

      high: 'good',
      unknown: 'unknown'
    }.freeze

    attr_accessor :count

    def initialize(total, step, limit, factor:)
      raise TypeError, 'total must be numeric' unless total.is_a?(Numeric)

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
