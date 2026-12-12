defmodule HologramSkeleton.Room do
  use Hologram.Entity

  attribute :name, :string

  relationship :posts, [HologramSkeleton.Post], inverse: room

  derived :post_count, :integer, fn posts -> count(posts) end

  allow :read
end
