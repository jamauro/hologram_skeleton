use Hologram.DB

alias HologramSkeleton.Marker
alias HologramSkeleton.Post
alias HologramSkeleton.Room

room = DB.create!(Room.new(%{name: "general"}))
DB.create!(Marker.new(%{room_id: room.id}))
root = DB.create!(Post.new(%{body: "Root", room_id: room.id}))

Enum.each(1..300, fn i ->
  %{body: "Post #{String.pad_leading("#{i}", 3, "0")}", room_id: room.id, parent_id: root.id}
  |> Post.new()
  |> DB.create!()
end)
