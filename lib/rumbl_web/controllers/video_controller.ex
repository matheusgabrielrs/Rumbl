defmodule RumblWeb.VideoController do
  use RumblWeb, :controller

  alias Rumbl.Multimedia

  def index(conn, _params) do
    videos = Multimedia.list_videos()
    render(conn, :index, videos: videos)
  end

  def show(conn, %{"id" => id}) do
    case Multimedia.get_video(id) do
      nil ->
        conn
        |> put_flash(:error, "Video not found.")
        |> redirect(to: ~p"/videos")

      video ->
        render(conn, :show, video: video)
    end
  end
end
