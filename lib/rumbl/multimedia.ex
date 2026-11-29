defmodule Rumbl.Multimedia do
  @moduledoc """
  The Multimedia context.
  """
  alias Rumbl.Multimedia.Video

  def list_videos do
    [
      %Video{id: "1", title: "Curso Python #01 - Seja um Programador", url: "https://www.youtube.com/watch?v=S9uPNppGsGo"},
      %Video{id: "2", title: "Introdução a Algoritmos - Curso de Algoritmos #01", url: "https://www.youtube.com/watch?v=8mei6uVttho"},
      %Video{id: "3", title: "Curso de Java #01 - História do Java", url: "https://www.youtube.com/watch?v=sTX0UEplF54"}
    ]
  end

  def get_video(id) do
    Enum.find(list_videos(), fn video -> video.id == id end)
  end

  @doc """
  Extracts the YouTube video ID from the common URL formats:
  `youtube.com/watch?v=ID`, `youtu.be/ID`, `youtube.com/embed/ID` and `youtube.com/shorts/ID`.

  Returns `nil` when the URL is not a recognized YouTube URL.
  """
  def youtube_id(url) when is_binary(url) do
    uri = URI.parse(url)
    host = String.replace_prefix(uri.host || "", "www.", "")
    segments = String.split(uri.path || "", "/", trim: true)

    id =
      case {host, segments} do
        {"youtu.be", [id | _]} -> id
        {h, ["embed", id | _]} when h in ["youtube.com", "m.youtube.com", "youtube-nocookie.com"] -> id
        {h, ["shorts", id | _]} when h in ["youtube.com", "m.youtube.com"] -> id
        {h, ["watch"]} when h in ["youtube.com", "m.youtube.com"] ->
          uri.query |> Kernel.||("") |> URI.decode_query() |> Map.get("v")
        _ -> nil
      end

    if is_binary(id) and Regex.match?(~r/\A[\w-]{11}\z/, id), do: id
  end

  def youtube_id(_), do: nil
end
