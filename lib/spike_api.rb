# frozen_string_literal: true

# Fixture namespace used to test breaking change detection.
module SpikeApi
  # Constant that stays.
  STAYS = 1
  # Constant that is removed.
  REMOVED_CONST = 2
  # Constant whose value changes.
  CHANGED_CONST = 'one'
  # Constant that is made private.
  HIDDEN_CONST = 3
  private_constant :HIDDEN_CONST

  # Module that is removed.
  module RemovedModule
    # Method of the removed module.
    def self.helper; end
  end

  # Class that is removed.
  class RemovedClass
    # Method of the removed class.
    def run; end
  end

  # Mixin with methods.
  module Greeter
    # Greets that stays.
    def hello; end

    # Mixin method that is removed.
    def goodbye; end
  end

  # Second mixin.
  module Walker
    # Walks.
    def walk; end
  end

  # Mixin that class methods come from.
  module ClassTools
    # Class-level mixin method.
    def tool; end
  end

  # Module with module functions.
  module Tools
    # Module function that stays.
    def self.keep; end

    # Module function that is removed.
    def self.drop; end

    # Module function that becomes an instance method.
    def flip; end
  end

  # Base class of the hierarchy.
  class Animal
    # Method that lives in the superclass.
    def breathe; end

    # Method that will move to the superclass.
    def eat; end
  end

  # Other base class.
  class Plant
    # Grows.
    def grow; end
  end

  # Class whose superclass changes.
  class Dog < Animal
    # Barks.
    def bark; end
  end

  # Class that includes and extends mixins.
  class Widget
    include Greeter
    include Walker
    extend ClassTools

    # Constant that stays.
    LIMIT = 10
    # Constant that is removed.
    OLD_LIMIT = 5
    # Constant whose value changes.
    MODE = :fast

    # Reader that is removed.
    attr_reader :reader_gone
    # Writer that is removed.
    attr_writer :writer_gone
    # Accessor that is removed.
    attr_accessor :accessor_gone
    # Accessor that loses its writer.
    attr_accessor :loses_writer
    # Accessor that stays.
    attr_accessor :kept

    # Nested class that is removed.
    class Inner
      # Method of the nested class.
      def inside; end
    end

    # Nested class that stays.
    class Stays
      # Method that is removed from the nested class.
      def gone; end
    end

    # Creates a widget.
    def initialize(name); end

    # Method that is removed.
    def remove_me; end

    # Class method that is removed.
    def self.remove_class_method; end

    # Comparison operator that is removed.
    def <=>(other); end

    # Element reader that is removed.
    def [](index); end

    # Method that becomes private.
    def make_private; end
    private :make_private

    # Method that becomes protected.
    def make_protected; end
    protected :make_protected

    # Instance method that becomes a class method.
    def self.to_class; end

    # Class method that becomes an instance method.
    def to_instance; end

    # Class method that becomes private.
    def self.hide_class; end
    private_class_method :hide_class

    # Method that is renamed.
    def old_name; end

    # Method with an alias that is removed.
    def real; end
    alias old_alias real

    # Method that moves to the included mixin.
    def to_mixin; end

    # Method that loses its writer-like setter.
    def value=(val); end

    class << self
      # Singleton method that is removed.
      def singleton_gone; end

      # Singleton method that stays.
      def singleton_kept; end
    end

    # Method that is made protected later.
    def stays_public; end
    protected :stays_public
  end

  # Class with positional parameter changes.
  class Positional
    # Gains a required parameter.
    def add_required(a); end

    # Loses a parameter.
    def drop_param(a, b); end

    # Parameter is renamed.
    def rename_param(first, second); end

    # Optional parameter becomes required.
    def opt_to_req(a, b = 1); end

    # Required parameter becomes optional.
    def req_to_opt(a, b); end

    # Default value changes.
    def default_changes(a = 1); end

    # Parameters are swapped.
    def swap(first, second); end

    # Positional parameter becomes a keyword.
    def pos_to_kw(a, b); end

    # Keyword becomes a positional parameter.
    def kw_to_pos(a, b:); end

    # Splat is removed.
    def splat_removed(a, *rest); end

    # Method that is renamed with parameters.
    def renamed_with_args(a, b); end

    # Gains a required parameter in the middle.
    def add_middle(a, c); end

    # Constructor-like factory that gains a parameter.
    def self.build(a); end
  end

  # Class with keyword parameter changes.
  class Keywords
    # Gains a required keyword.
    def add_kw_required(a); end

    # Loses a keyword.
    def drop_kw(a, flag: true); end

    # Keyword is renamed.
    def rename_kw(a, old: 1); end

    # Optional keyword becomes required.
    def kw_opt_to_req(a, flag: true); end

    # Required keyword becomes optional.
    def kw_req_to_opt(a, flag:); end

    # Keyword default changes.
    def kw_default(a, flag: true); end

    # Double splat is removed.
    def dsplat_removed(a, **opts); end

    # Block parameter is removed.
    def block_removed(a, &blk); end

    # Block parameter is renamed.
    def block_renamed(a, &blk); end

    # Keyword splat is added where none was.
    def dsplat_added(a, flag: true); end

    # Second keyword removed.
    def drop_second_kw(a, one: 1, two: 2); end
  end

  # Class that will gain optional things.
  class Additive
    # Gains an optional parameter.
    def gain_optional(a); end

    # Gains an optional keyword.
    def gain_kw(a); end

    # Gains a splat.
    def gain_splat(a); end

    # Gains a double splat.
    def gain_dsplat(a); end

    # Gains a block parameter.
    def gain_block(a); end

    # Required parameter becomes optional.
    def relax(a, b); end

    # Method that becomes public.
    def reveal; end

    # Documentation changes only.
    def doc_only; end

    # Method that is deprecated later.
    def deprecate_me; end
  end

  # Struct whose members change.
  Point = Struct.new(:x, :y)

  # Class that is a module later.
  class WillBeModule
    # Method.
    def m; end
  end

  # Module that is a class later.
  module WillBeClass
    # Method.
    def self.m; end
  end

  # Module that includes another module.
  module Composed
    include Greeter
    # Method.
    def composed; end
  end

  # Namespace whose class moves.
  module OldHome
    # Class that moves to another namespace.
    class Mover
      # Method.
      def go; end
    end
  end

  # Namespace that receives the class.
  module NewHome
    # Placeholder constant.
    PLACE = 1
  end

  # Class with private constant.
  class Secret
    # Constant that becomes private.
    CODE = 42
    private_constant :CODE
    # Constant that stays public.
    OPEN = 1
  end
end
