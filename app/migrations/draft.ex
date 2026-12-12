defmodule HologramSkeleton.Migrations.Draft do
  @moduledoc false

  use Hologram.Migration

  create_entity_type HologramSkeleton.Marker do
    add_relationship :room, HologramSkeleton.Room
  end

  create_entity_type HologramSkeleton.Post do
    add_attribute :body, :string
    add_relationship :room, HologramSkeleton.Room
    add_relationship :parent, HologramSkeleton.Post, optional: true
  end

  create_entity_type HologramSkeleton.Room do
    add_attribute :name, :string
  end
end
