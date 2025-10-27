defmodule Greeting do
  @moduledoc """
  A simple greeting module.
  """

  @doc """
  Returns a greeting message.
  """
  def hello(name \\ "World") do
    "Hello, #{name}!"
  end

  @doc """
  Returns a goodbye message.
  """
  def goodbye(name \\ "World") do
    "Goodbye, #{name}!"
  end
end