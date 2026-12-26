defmodule TilWeb.HealthControllerTest do
  use TilWeb.ConnCase

  test "GET /health answers", %{conn: conn} do
    assert conn |> get("/health") |> response(200) == "ok"
  end
end
