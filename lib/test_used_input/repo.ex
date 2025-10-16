defmodule TestUsedInput.Repo do
  use Ecto.Repo,
    otp_app: :test_used_input,
    adapter: Ecto.Adapters.SQLite3
end
