defmodule HologramSkeleton.ListPage do
  use Hologram.Page
  use Hologram.DB

  alias HologramSkeleton.Post

  route "/list"

  layout HologramSkeleton.DefaultLayout

  derived :posts, [Post], fn ->
    Post
    |> sort(body: :desc)
    |> take(5)
  end

  def template do
    ~HOLO"""
    <h1>List only</h1>
    {%for post <- @posts}<p>{post.body}</p>{/for}
    """
  end
end
