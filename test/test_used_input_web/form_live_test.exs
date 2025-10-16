defmodule TestUsedInputWeb.FormLiveTest do
  use TestUsedInputWeb.ConnCase
  import Phoenix.LiveViewTest

  test "displays errors when input is invalid and has been touched", %{conn: conn} do
    {:ok, view, _html} = live(conn, "/form")

    # Simulate user input that is too short for first_name
    form_data = %{"user" => %{"first_name" => "Joe"}}

    view
    |> element("#user-form")
    |> render_change(form_data)

    # Assert that the error message is displayed
    assert render(view) =~ "should be at least 5 character(s)"
    refute render(view) =~ "should be at least 10 character(s)"
  end
end
