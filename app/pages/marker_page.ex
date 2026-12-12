defmodule HologramSkeleton.MarkerPage do
  use Hologram.Page
  use Hologram.DB

  alias HologramSkeleton.Marker
  alias HologramSkeleton.Post

  route "/marker"

  layout HologramSkeleton.DefaultLayout

  derived :posts, [Post], fn ->
    Post
    |> sort(body: :desc)
    |> take(5)
  end

  derived :marker, Marker, fn ->
    Marker
    |> include(post_count)
    |> one()
  end

  def template do
    ~HOLO"""
    <h1>Marker.post_count: {@marker && @marker.post_count}</h1>
    {%for post <- @posts}<p>{post.body}</p>{/for}
    """
  end
end
