def aggregate_time_series(series1, series2)
  i = j = 0
  result = []
  while i < series1.length && j < series2.length
    a, x = series1[i]
    b, y = series2[j]
    result << [[a, b].min, x + y]
    i += 1 if a <= b
    j += 1 if b <= a
  end
  result + series1[i..-1] + series2[j..-1]
end
