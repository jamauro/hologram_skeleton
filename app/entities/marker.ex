defmodule HologramSkeleton.Marker do
  use Hologram.Entity, sync_mode: :lazy

  relationship :room, HologramSkeleton.Room

  derived :post_count, :integer, fn room -> count(room.posts) end

  allow :read
end
