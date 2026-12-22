# frozen_string_literal: true

# Spike fixture that exercises every kind of public API change.
module SpikeApi
  # Greets.
  module Greeter
    # Says hello.
    def hello; end
  end

  # Walks.
  module Walker
    # Walks.
    def walk; end
  end

  # Class-level tools.
  module ClassTools
    # A tool.
    def tool; end
  end

  # Base plant.
  class Plant
    # Grows.
    def grow; end
  end

  # Base animal.
  class Animal
    # Breathes.
    def breathe; end
  end

  # Add method.
  class AddMethod
    # One.
    def one; end
  end

  # Constant host.
  module ConstHost
    # Stays.
    STAYS = 1
  end

  # Accessor add.
  class AddAccessor
    # Kept.
    attr_accessor :kept
  end

  # Opt positional add.
  class AddOptPos
    # Run.
    def run(a); end
  end

  # Opt keyword add.
  class AddOptKw
    # Run.
    def run(a); end
  end

  # Splat add.
  class AddSplat
    # Run.
    def run(a); end
  end

  # Double splat add.
  class AddDsplat
    # Run.
    def run(a); end
  end

  # Block add.
  class AddBlock
    # Run.
    def run(a); end
  end

  # Required to optional.
  class ReqToOpt
    # Run.
    def run(a, b); end
  end

  # Doc change.
  class DocOnly
    # Old doc.
    def run; end
  end

  # Deprecate.
  class Deprecate
    # Run.
    def run; end
  end

  # Alias add.
  class AliasAdd
    # Run.
    def run; end
  end

  # Private to public.
  class PrivToPub
    # Run.
    def run; end
    private :run
  end

  # Move up parent.
  class MvParent
    # Other.
    def other; end
  end

  # Move up child.
  class MvChild < MvParent
    # Moves up.
    def moves; end
  end

  # Move to mixin.
  module MvMixin
    # Other.
    def other; end
  end

  # Move to mixin host.
  class MvHost
    include MvMixin
    # Moves.
    def moves; end
  end

  # Redeclare.
  class Redeclare
    # Run.
    def run; end
  end

  # Body change.
  class BodyChange
    # Run.
    def run
      1
    end
  end

  # Reorder.
  class Reorder
    # First.
    def first; end

    # Second.
    def second; end
  end

  # Private rename.
  class PrivRename
    # Public.
    def pub; end

    private

    # Hidden.
    def secret; end
  end

  # Positional rename.
  class PosRename
    # Run.
    def run(first, second); end
  end

  # Block rename.
  class BlockRename
    # Run.
    def run(a, &blk); end
  end

  # Include add.
  class IncludeAdd
    # Own.
    def own; end
  end

  # Extend add.
  class ExtendAdd
    # Own.
    def own; end
  end

  # Gain optional.
  class GainOptional
    # Run.
    def run(a); end
  end

  # Keyword required to opts.
  class KwReqToOpts
    # Run.
    def run(a, flag:); end
  end

  # Relax.
  class Relax
    # Run.
    def run(a, b); end
  end

  # Private add.
  class PrivAdd
    # Public.
    def pub; end
  end

  # Protected add.
  class ProtAdd
    # Public.
    def pub; end
  end

  # Private constant value.
  class PrivConst
    # Hidden.
    HIDDEN = 1
    private_constant :HIDDEN
  end

  # Nested add.
  class NestedAdd
    # Own.
    def own; end
  end

  # Struct add.
  StructAdd = Struct.new(:x, :y)

  # Constant reorder.
  module ConstReorder
    # One.
    ONE = 1
    # Two.
    TWO = 2
  end

  # Keyword reorder.
  class KwReorder
    # Run.
    def run(a, one: 1, two: 2); end
  end

  # Reader to def.
  class ReaderToDef
    # Value.
    attr_reader :value
  end

  # Explicit object.
  class ExplicitObject
    # Run.
    def run; end
  end

  # Comparable add.
  class ComparableAdd
    # Compare.
    def <=>(other); end
  end

  # Class method add.
  class ClassMethodAdd
    # Own.
    def self.own; end
  end

  # Module function add.
  module ModFnAdd
    # Own.
    def self.own; end
  end

  # Alias method add.
  class AliasMethodAdd
    # Run.
    def run; end
  end

  # Default value.
  class DefaultValue
    # Run.
    def run(a = 1); end
  end

  # Constant value.
  module ConstValue
    # Mode.
    MODE = 'one'
  end

  # Doc added to yield.
  class YieldDoc
    # Run.
    def run; end
  end

  # Includes and extends.
  class IncExt
    include Walker
    extend ClassTools
    # Own.
    def own; end
  end

  # Composed module.
  module Composed
    include Greeter
    # Own.
    def composed; end
  end

  # Dog.
  class Dog < Animal
    # Barks.
    def bark; end
  end

  # Positional to keyword.
  class PosToKw
    # Run.
    def run(a, b); end
  end

  # Keyword to positional.
  class KwToPos
    # Run.
    def run(a, b:); end
  end

  # Splat to double splat.
  class SplatToDsplat
    # Run.
    def run(*args); end
  end

  # Accessor to writer.
  class AccToWriter
    # Value.
    attr_writer :value
  end

  # Protected to private.
  class ProtToPriv
    # Own.
    def own; end

    private

    # Guarded.
    def guarded; end
  end

  # Class method rename.
  class ClassMethodRename
    # Fresh.
    def self.fresh; end
  end

  # Cat.
  class Cat
    # Meows.
    def meow; end
  end

  # Constructor optional.
  class CtorOptRemoved
    # Creates.
    def initialize(a); end
  end

  # Splat to named.
  class SplatToNamed
    # Create.
    def self.create(a); end
  end

  # Optional removed.
  class OptParamRemoved
    # Run.
    def run(a, b = 1); end
  end

  # Keyword rename on class method.
  class KwRenameClass
    # Build.
    def self.build(a, style: 1); end
  end

  # Multi attr.
  class MultiAttrDrop
    # Attributes.
    attr_accessor :a
  end

  # Predicate rename.
  class PredicateRename
    # Ready.
    def ready; end
  end

  # Constant rename.
  module ConstRename
    # New.
    FOO_NEW = 1
  end

  # Singleton attr.
  class SingletonAttr
    class << self
    end
  end

  # Struct reorder.
  StructReorder = Struct.new(:y, :x)

  # Private def.
  class PrivateDef
    # Run.
    private def run; end
  end

  # Private new.
  class PrivateNew
    private_class_method :new
    # Run.
    def run; end
  end

  # Operator removed.
  class OpRemoved
    # Other.
    def other; end
  end

  # Operator param.
  class OpParam
    # Plus.
    def +(other, extra); end
  end

  # Module function removed.
  module ModFnRemoved
    # Helper.
    def helper; end
  end

  # Nested module constant.
  module NestedConstHost
    # Inner module.
    module Inner
      # Stays.
      KEPT = 2
    end
  end

  # Comparable removed.
  class ComparableRemoved
    # Compare.
    def <=>(other); end
  end

  # Attr rename.
  class AttrRename
    # Fresh.
    attr_reader :fresh
  end

  # Kw required add on class method.
  class KwReqClass
    # Build.
    def self.build(a, need:); end
  end

  # Class to module.
  module ToModule
    # Run.
    def run; end
  end

  # Const in class removed.
  class ConstGone
    # Own.
    def own; end
  end
end
