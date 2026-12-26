defmodule TilWeb.HealthController do
  use TilWeb, :controller

  def index(conn, _params), do: text(conn, "ok")
end
