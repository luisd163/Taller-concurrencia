defmodule Taller do
  def main do
    matriz = [
      [1, 2, 3, 4],
      [1, 2, 3, 4],
      [1, 2, 3, 4],
      [1, 2, 3, 4]
    ]

    pid1 = Task.async(Taller, :t1, [matriz])
    pid2 = Task.async(Taller, :t2, [matriz])

    a = Task.await(pid1)
    b = Task.await(pid2)

    c = s3(a, b)

    s4(c)
  end

  def t1(matriz) do
    "Tarea 1 #{inspect(self())}" |> IO.puts()
    sumar_inferior(matriz)
  end

  def sumar_inferior([fila | resto], index_fila, _columna) do
    suma_fila = suma_bajo_diagonal(fila, index_fila, 0)
    suma_fila + sumar_inferior(resto, index_fila + 1, 0)
  end

  def sumar_inferior([], _fila, _col), do: 0
  def sumar_inferior(matriz), do: sumar_inferior(matriz, 0, 0)

  def suma_bajo_diagonal([], _fila, _col), do: 0

  def suma_bajo_diagonal([x | xs], index_fila, index_columna) do
    if index_columna < index_fila do
      x + suma_bajo_diagonal(xs, index_fila, index_columna + 1)
    else
      suma_bajo_diagonal(xs, index_fila, index_columna + 1)
    end
  end

  def recorrer_matriz([], _index_fila), do: {0, 0}

  def recorrer_matriz([fila | resto], index_fila) do
    {suma_fila, cont_fila} = recorrer_fila(fila, index_fila, 0)
    {suma_restante, cont_restante} = recorrer_matriz(resto, index_fila + 1)
    {suma_fila + suma_restante, cont_fila + cont_restante}
  end

  def recorrer_fila([], _fila, _col), do: {0, 0}

  def recorrer_fila([x | xs], index_fila, index_columna) do
    if index_columna > index_fila do
      {suma, conteo} = recorrer_fila(xs, index_fila, index_columna + 1)
      {x + suma, conteo + 1}
    else
      recorrer_fila(xs, index_fila, index_columna + 1)
    end
  end

  def t2(matriz) do
    "Tarea 2 #{inspect(self())}" |> IO.puts()
    {suma, conteo} = recorrer_matriz(matriz, 0)
    if conteo == 0, do: 0, else: suma / conteo
  end

  def s3(a, b) do
    "S3" |> IO.puts()
    a * b
  end

  def s4(c) do
    "S4" |> IO.puts()
    IO.puts(c)
  end
end

Taller.main()
