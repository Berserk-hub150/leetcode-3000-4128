def assign_umbrella(rain)
    n = 0
    a = 0
    b = 0
    i = 0
    out = []
    n = rain.length
    out = Array.new(n, 0)
    a = 0
    b = 0
    i = 0
    while (i < n)
        if (rain[i] == 0)
            out[i] = 0
        else
            if ((a <= b) && ((i + 1) < n) && (rain[(i + 1)] == 1))
                out[i] = 1
                a = (a + 1)
            else
                out[i] = 2
                b = (b + 1)
            end
        end
        i = (i + 1)
    end
    return Array.new(n) { |iResult| ["None","Alice","Bob"][out[iResult]] }
end
