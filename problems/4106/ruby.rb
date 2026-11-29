def find_mismatched_segments(s1, s2)
    n = 0
    count = 0
    i = 0
    j = 0
    out = []
    n = s1.length
    out = Array.new((2 * n), 0)
    count = 0
    i = 0
    while (i < n)
        if (s1.getbyte(i) == s2.getbyte(i))
            i = (i + 1)
        else
            j = (i + 1)
            while ((j < n) && (s1.getbyte(j) != s2.getbyte(j)))
                j = (j + 1)
            end
            out[(2 * count)] = i
            out[((2 * count) + 1)] = j
            count = (count + 1)
            i = j
        end
    end
    return Array.new(count) { |iResult| [s1[out[2*iResult]...out[2*iResult+1]],s2[out[2*iResult]...out[2*iResult+1]]] }
end
