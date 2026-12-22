# frozen_string_literal: true

# Verification fixture.
module SpikeV25

  # A helper module.
  module Helper
    # Helps.
    def help
      nil
    end
  end

  # A parent.
  class Parent
    # Parent method.
    def p
      nil
    end
  end

  # A service.
  class Svc
    

  # Renamed. Uses +a+ +b+ +c+ +alpha+ +beta+ +rest+ +block+ +a:+ +c:+ +alpha:+ +beta:+.
  def new_m
    nil
  end
  # Positional added. Uses +a+ +b+ +c+ +alpha+ +beta+ +rest+ +block+ +a:+ +c:+ +alpha:+ +beta:+.
  def pos_add(a, b)
    nil
  end
  # Positional removed. Uses +a+ +b+ +c+ +alpha+ +beta+ +rest+ +block+ +a:+ +c:+ +alpha:+ +beta:+.
  def pos_rm(a)
    nil
  end
  # Optional added. Uses +a+ +b+ +c+ +alpha+ +beta+ +rest+ +block+ +a:+ +c:+ +alpha:+ +beta:+.
  def opt_add(a, b = 1)
    nil
  end
  # Keyword renamed. Uses +a+ +b+ +c+ +alpha+ +beta+ +rest+ +block+ +a:+ +c:+ +alpha:+ +beta:+.
  def kw_ren(beta:)
    nil
  end
  # Keyword required added. Uses +a+ +b+ +c+ +alpha+ +beta+ +rest+ +block+ +a:+ +c:+ +alpha:+ +beta:+.
  def kw_add(a:, c:)
    nil
  end
  # Keyword to positional. Uses +a+ +b+ +c+ +alpha+ +beta+ +rest+ +block+ +a:+ +c:+ +alpha:+ +beta:+.
  def kw_pos(a)
    nil
  end
  # Default changed. Uses +a+ +b+ +c+ +alpha+ +beta+ +rest+ +block+ +a:+ +c:+ +alpha:+ +beta:+.
  def def_chg(a = 2)
    nil
  end
  # Splat added. Uses +a+ +b+ +c+ +alpha+ +beta+ +rest+ +block+ +a:+ +c:+ +alpha:+ +beta:+.
  def splat(a, *rest)
    nil
  end
  # Block added. Uses +a+ +b+ +c+ +alpha+ +beta+ +rest+ +block+ +a:+ +c:+ +alpha:+ +beta:+.
  def blk(a, &block)
    nil
  end
  # A much longer description of it. Uses +a+ +b+ +c+ +alpha+ +beta+ +rest+ +block+ +a:+ +c:+ +alpha:+ +beta:+.
  def doc_only
    nil
  end
  # Deprecated. Deprecated: use other. Uses +a+ +b+ +c+ +alpha+ +beta+ +rest+ +block+ +a:+ +c:+ +alpha:+ +beta:+.
  def dep
    nil
  end
  # Aliased. Uses +a+ +b+ +c+ +alpha+ +beta+ +rest+ +block+ +a:+ +c:+ +alpha:+ +beta:+.
  def al
    nil
  end
  alias_method :al2, :al

  # Reader.
  attr_reader :acc
  # Reader to accessor reverse.
  attr_accessor :acc2

  # Visibility.
  def vis
    nil
  end
  private :vis


  # Constant.
  LIMIT = 20
  # Constant removed.
  KEPT = 1
  end

  # A module becomes a class.
  class Kind
    # Does.
    def self.go
      nil
    end
  end

  # Class methods.
  class Cm
    # Class method.
    def make
      nil
    end
  end

  # Initialize.
  class Init
    # Creates it. Uses +a+ +b+.
    def initialize(a, b)
      @a = a
    end
  end

  # Removed class.
end
