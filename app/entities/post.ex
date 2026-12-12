defmodule HologramSkeleton.Post do
  use Hologram.Entity, sync_mode: :lazy

  attribute :body, :string

  relationship :room, HologramSkeleton.Room
  relationship :parent, __MODULE__, optional: true
  relationship :replies, [__MODULE__], inverse: parent

  derived :reply_count, :integer, fn replies -> count(replies) end

  allow :read
end
