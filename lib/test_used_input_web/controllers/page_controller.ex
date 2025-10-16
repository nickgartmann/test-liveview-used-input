defmodule TestUsedInputWeb.PageController do
  use TestUsedInputWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
