defmodule HologramSkeleton.TotalPage do
  use Hologram.Page
  use Hologram.DB

  alias HologramSkeleton.Post

  route "/total"

  layout HologramSkeleton.DefaultLayout

  derived :posts, [Post], fn ->
    Post
    |> sort(body: :desc)
    |> take(5)
  end

  derived :total, :integer, fn ->
    Post
    |> filter(parent_id != nil)
    |> count()
  end

  def template do
    ~HOLO"""
    <h1>Page count: {@total}</h1>
    {%for post <- @posts}<p>{post.body}</p>{/for}
    """
  end
end
