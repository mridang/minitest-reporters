# frozen_string_literal: true

# Fourth spike fixture for the v23 round.
module Spike4


  # Class that gains a reader.
  class GainsReader
    # Gained reader.
    attr_reader :gained

    # Stays.
    def stays; end
  end


  # Module of functions that gains one.
  module Utils
    module_function

    # Stays.
    def kept(a); end

    # Gained.
    def fresh(a); end
  end


  # Empty marker module.
  module Marker; end

  # Class that includes the marker.
  class GainsMarker
    include Marker

    # Stays.
    def stays; end
  end


  # Module of class methods.
  module ClassApi
    # Provided class method.
    def build_it; end
  end

  # Class that extends the module.
  class GainsExtend
    extend ClassApi

    # Stays.
    def stays; end
  end


  # Class that becomes comparable.
  class GainsComparable
    include Comparable

    # Compares.
    def <=>(other); end
  end


  # Parent that gains a method.
  class MoveUpParent
    # Moved up.
    def moved; end
  end

  # Child that loses a method to its parent.
  class MoveUpChild < MoveUpParent; end


  # Class that gains an alias.
  class GainsAlias
    # Original.
    def original; end

    alias_method :copy, :original
  end


  # Class whose method is renamed with an alias kept.
  class RenameKeeps
    # New name.
    def new_name; end

    alias_method :old_name, :new_name
  end


  # Class whose keyword parameters are reordered.
  class KwReorder
    # Runs.
    def run(b:, a:); end
  end


  # Class with a documentation-only change, now described at more length.
  class DocOnly
    # New description.
    #
    # Returns nothing in particular.
    def run(a); end
  end


  # Class whose constructor gains an optional parameter.
  class InitOpt
    # Builds it.
    def initialize(a); end
  end


  # Class whose constructor gains an optional keyword.
  class InitKw
    # Builds it.
    def initialize(a); end
  end


  # Class that gains a class method.
  class GainsClassMethod
    # Stays.
    def stays; end
  end


  # Class that gains a nested class.
  class GainsNested
    # Stays.
    def stays; end
  end


  # First of two classes.
  class OrderOne
    # Runs.
    def run; end
  end

  # Second of two classes.
  class OrderTwo
    # Runs.
    def run; end
  end


  # Class whose constant gets frozen.
  class FrozenConst
    # The names.
    NAMES = %w[a b]
  end


  # Class whose private class method is renamed.
  class PrivateClassMethod
    # Stays.
    def self.stays; end

    # Private helper.
    def self.helper_old; end
    private_class_method :helper_old
  end


  # Class whose private method changes its signature.
  class PrivateSig
    # Stays.
    def stays; end

    # Private helper.
    def inner(a); end
    private :inner
  end


  # Class whose private constant is exposed.
  class ExposedConst
    # Hidden value.
    SECRET = 3
    private_constant :SECRET
  end


  # Class whose reader becomes an accessor.
  class ReaderToAccessor
    # The value.
    attr_reader :value
  end


  # Class that gains a constant.
  class GainsConstant
    # Stays.
    def stays; end
  end


  # Class that gains a private method.
  class GainsPrivate
    # Stays.
    def stays; end
  end


  # Parent that loses a method to its child.
  class MoveDownParent
    # Moved down.
    def moved; end
  end

  # Child that gains the method.
  class MoveDownChild < MoveDownParent; end


  # Module with a method.
  module Mixed
    # Mixed in.
    def mixed; end
  end

  # Class that stops including a module.
  class StopsInclude
    include Mixed

    # Stays.
    def stays; end
  end


  # Module of class methods.
  module ClassApi2
    # Provided class method.
    def build_it; end
  end

  # Class that stops extending a module.
  class StopsExtend
    extend ClassApi2

    # Stays.
    def stays; end
  end


  # Class whose accessor becomes a reader.
  class AccessorToReader
    # The value.
    attr_accessor :value
  end


  # Class whose old alias is removed.
  class AliasRemoved
    # New name.
    def new_name; end

    alias_method :old_name, :new_name
  end


  # Class whose keyword parameter is renamed.
  class KwRenamed
    # Runs.
    def run(size:); end
  end


  # Module of functions that loses one.
  module Utils2
    module_function

    # Stays.
    def kept(a); end

    # Goes.
    def gone(a); end
  end


  # Class whose class method becomes an instance method.
  class ClassToInstance
    # Builds it.
    def self.build(a); end
  end


  # Class whose public class method becomes private.
  class ClassMethodPrivate
    # Makes one.
    def self.make; end
  end


  # Struct that loses a member.
  Pair = Struct.new(:left, :right)


  # Unrelated parent.
  class OtherParent
    # Other.
    def other; end
  end

  # Original parent.
  class OriginalParent
    # Original.
    def original; end
  end

  # Class whose superclass changes.
  class ChangesSuper < OriginalParent
    # Stays.
    def stays; end
  end


  # Outer class that loses a nested class.
  class Outer
    # Stays.
    def stays; end

    # Nested class.
    class Inner
      # Runs.
      def run; end
    end
  end


  # Module that becomes a class.
  module ModuleToClass
    # Stays.
    def stays; end
  end


  # Class whose constructor loses an optional parameter.
  class InitLoses
    # Builds it.
    def initialize(a, b = nil); end
  end


  # Class that is new.
  class FreshClass
    # New method.
    def fresh; end
  end
end
