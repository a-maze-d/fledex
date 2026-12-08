# Copyright 2026, Matthias Reik <fledex@reik.org>
#
# SPDX-License-Identifier: Apache-2.0
defmodule Fledex.Driver.Impl.Spi.SpiTest do
  use ExUnit.Case, async: false

  describe "test basic spi functionality" do
    test "callback check" do
      defmodule TestSpi do
        use Fledex.Driver.Impl.Spi

        @impl Fledex.Driver.Interface
        def configure(config) do
          config
        end

        @impl Fledex.Driver.Impl.Spi
        def convert_to_bits(_rgbw, _config) do
          <<>>
        end
      end

      assert TestSpi.__info__(:functions) |> Enum.member?({:convert_to_bits, 2})
      assert TestSpi.__info__(:functions) |> Enum.member?({:configure, 1})

      assert TestSpi.__info__(:attributes) |> Keyword.get_values(:behaviour) == [
               [Fledex.Driver.Impl.Spi],
               [Fledex.Driver.Interface]
             ]
    end
  end
end
