defmodule Bizdays.OutOfBoundsError do
  @moduledoc """
  Raised when a valid ISO date lies outside a calendar's inclusive boundaries.
  """

  defexception [:date, :first_date, :last_date]

  @type t :: %__MODULE__{
          date: Date.t(),
          first_date: Date.t(),
          last_date: Date.t()
        }

  @impl true
  def message(%__MODULE__{date: date, first_date: first_date, last_date: last_date}) do
    "date #{date} is outside the calendar boundaries #{first_date}..#{last_date}"
  end
end
