defmodule TestUsedInputWeb.FormLive do
  use TestUsedInputWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    form_data = %{
      "first_name" => "",
      "last_name" => ""
    }

    assign(socket, form: to_form(cast(%{}, form_data), as: :user))
    |> then(&{:ok, &1})
  end

  @impl true
  def handle_event("validate", %{"user" => user_params}, socket) do
    form = to_form(cast(%{}, user_params), as: :user)

    assign(socket, form: form)
    |> then(&{:noreply, &1})
  end

  def cast(val, params) do
    changeset =
      {val,
       %{
         first_name: :string,
         last_name: :string
       }}
      |> Ecto.Changeset.cast(params, [:first_name, :last_name])
      |> Ecto.Changeset.validate_required([:first_name, :last_name])
      |> Ecto.Changeset.validate_length(:first_name, min: 5)
      |> Ecto.Changeset.validate_length(:last_name, min: 10)

    {_, changeset} = Ecto.Changeset.apply_action(changeset, :insert)
    changeset
  end

  @impl true
  def render(assigns) do
    ~H"""
    <.form
      for={@form}
      id="user-form"
      phx-change="validate"
    >
      <.input
        type="text"
        field={@form[:first_name]}
      />

      <.input
        type="text"
        field={@form[:last_name]}
      />
    </.form>
    """
  end
end
