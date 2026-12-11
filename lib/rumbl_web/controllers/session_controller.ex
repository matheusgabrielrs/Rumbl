defmodule RumblWeb.SessionController do
  use RumblWeb, :controller
  alias Rumbl.Accounts
  def new(conn, _) do
    render(conn, :new)
  end
  def create(conn, %{"session" => %{"username" => user, "password" => pass}}) do
    case Accounts.authenticate_by_username_and_pass(user, pass) do
      {:ok, user} ->
        conn
        |>RumblWeb.Auth.login(user)
        |> put_flash(:info, "Welcome back!")
        |> redirect(to: ~p"/")
      {:error, _reason} ->
        conn
        |> put_flash(:error, "Invalid username...")
        |> render(:new)
    end
  end

  def delete(conn, _) do
    conn
    |> RumblWeb.Auth.logout()
    |> put_flash(:info, "See you later!")
    |> redirect(to: ~p"/")
  end
end
