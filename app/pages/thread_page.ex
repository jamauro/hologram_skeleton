defmodule HologramSkeleton.ThreadPage do
  use Hologram.Page
  use Hologram.DB

  alias HologramSkeleton.Post

  route "/thread"

  layout HologramSkeleton.DefaultLayout

  derived :posts, [Post], fn ->
    Post
    |> sort(body: :desc)
    |> take(5)
  end

  derived :root, Post, fn ->
    Post
    |> filter(body: "Root")
    |> include(reply_count)
    |> one()
  end

  def template do
    ~HOLO"""
    <h1>Post.reply_count: {@root && @root.reply_count}</h1>
    {%for post <- @posts}<p>{post.body}</p>{/for}
    """
  end
end
