defmodule HologramSkeleton.RoomPage do
  use Hologram.Page
  use Hologram.DB

  alias HologramSkeleton.Post
  alias HologramSkeleton.Room

  route "/room"

  layout HologramSkeleton.DefaultLayout

  derived :posts, [Post], fn ->
    Post
    |> sort(body: :desc)
    |> take(5)
  end

  derived :room, Room, fn ->
    Room
    |> include(post_count)
    |> one()
  end

  def template do
    ~HOLO"""
    <h1>Room.post_count: {@room && @room.post_count}</h1>
    {%for post <- @posts}<p>{post.body}</p>{/for}
    """
  end
end
