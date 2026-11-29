defmodule RumblWeb.VideoHTML do
  use RumblWeb, :html
  embed_templates "video_html/*"

  @doc "Returns the YouTube embed URL for a video, or nil if its URL is not from YouTube."
  def embed_url(video) do
    case Rumbl.Multimedia.youtube_id(video.url) do
      nil -> nil
      id -> "https://www.youtube-nocookie.com/embed/#{id}"
    end
  end

  @doc "Returns the YouTube thumbnail URL for a video, or nil if its URL is not from YouTube."
  def thumbnail_url(video) do
    case Rumbl.Multimedia.youtube_id(video.url) do
      nil -> nil
      id -> "https://i.ytimg.com/vi/#{id}/mqdefault.jpg"
    end
  end

  @doc "Returns the URL host without the `www.` prefix, for compact display."
  def short_host(url) do
    (URI.parse(url).host || url) |> String.replace_prefix("www.", "")
  end
end
