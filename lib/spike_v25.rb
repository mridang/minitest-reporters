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
  class Svc < Parent
    include Helper


  # Renamed. Uses +a+ +b+ +c+ +alpha+ +beta+ +rest+ +block+ +a:+ +c:+ +alpha:+ +beta:+.
  def old_m
    nil
  end
  # Positional added. Uses +a+ +b+ +c+ +alpha+ +beta+ +rest+ +block+ +a:+ +c:+ +alpha:+ +beta:+.
  def pos_add(a)
    nil
  end
  # Positional removed. Uses +a+ +b+ +c+ +alpha+ +beta+ +rest+ +block+ +a:+ +c:+ +alpha:+ +beta:+.
  def pos_rm(a, b)
    nil
  end
  # Optional added. Uses +a+ +b+ +c+ +alpha+ +beta+ +rest+ +block+ +a:+ +c:+ +alpha:+ +beta:+.
  def opt_add(a)
    nil
  end
  # Keyword renamed. Uses +a+ +b+ +c+ +alpha+ +beta+ +rest+ +block+ +a:+ +c:+ +alpha:+ +beta:+.
  def kw_ren(alpha:)
    nil
  end
  # Keyword required added. Uses +a+ +b+ +c+ +alpha+ +beta+ +rest+ +block+ +a:+ +c:+ +alpha:+ +beta:+.
  def kw_add(a:)
    nil
  end
  # Keyword to positional. Uses +a+ +b+ +c+ +alpha+ +beta+ +rest+ +block+ +a:+ +c:+ +alpha:+ +beta:+.
  def kw_pos(a:)
    nil
  end
  # Default changed. Uses +a+ +b+ +c+ +alpha+ +beta+ +rest+ +block+ +a:+ +c:+ +alpha:+ +beta:+.
  def def_chg(a = 1)
    nil
  end
  # Splat added. Uses +a+ +b+ +c+ +alpha+ +beta+ +rest+ +block+ +a:+ +c:+ +alpha:+ +beta:+.
  def splat(a)
    nil
  end
  # Block added. Uses +a+ +b+ +c+ +alpha+ +beta+ +rest+ +block+ +a:+ +c:+ +alpha:+ +beta:+.
  def blk(a)
    nil
  end
  # Original. Uses +a+ +b+ +c+ +alpha+ +beta+ +rest+ +block+ +a:+ +c:+ +alpha:+ +beta:+.
  def doc_only
    nil
  end
  # Deprecated. Uses +a+ +b+ +c+ +alpha+ +beta+ +rest+ +block+ +a:+ +c:+ +alpha:+ +beta:+.
  def dep
    nil
  end
  # Aliased. Uses +a+ +b+ +c+ +alpha+ +beta+ +rest+ +block+ +a:+ +c:+ +alpha:+ +beta:+.
  def al
    nil
  end

  # Reader.
  attr_accessor :acc
  # Reader to accessor reverse.
  attr_reader :acc2

  # Visibility.
  def vis
    nil
  end
  

  # Constant.
  LIMIT = 10
  # Constant removed.
  GONE = 1
  end

  # A module becomes a class.
  module Kind
    # Does.
    def self.go
      nil
    end
  end

  # Class methods.
  class Cm
    # Class method.
    def self.make
      nil
    end
  end

  # Initialize.
  class Init
    # Creates it. Uses +a+ +b+.
    def initialize(a)
      @a = a
    end
  end

  # Removed class.
  class Gone
    # Does.
    def x
      nil
    end
  end
end
