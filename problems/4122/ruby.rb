def earliest_activation_times(n, edges, requiredSignals)
    m = 0
    i = 0
    top = 0
    u = 0
    t = 0
    e = 0
    time = 0
    v = 0
    pos = 0
    last = 0
    lastv = 0
    par = 0
    child = 0
    head = []
    nextEdge = []
    need = []
    out = []
    ht = []
    hv = []
    m = edges.length
    head = Array.new(n, (-1))
    nextEdge = Array.new(m, 0)
    i = 0
    while (i < m)
        u = edges[i][0]
        nextEdge[i] = head[u]
        head[u] = i
        i = (i + 1)
    end
    need = Array.new(n, 0)
    i = 0
    while (i < n)
        need[i] = requiredSignals[i]
        i = (i + 1)
    end
    out = Array.new(n, (-1))
    out[0] = 0
    ht = Array.new((m + 1), 0)
    hv = Array.new((m + 1), 0)
    top = 0
    u = 0
    t = 0
    while (u >= 0)
        e = head[u]
        while (e >= 0)
            time = (t + edges[e][2])
            v = edges[e][1]
            pos = top
            top = (top + 1)
            while (pos > 0)
                par = ((pos - 1) / 2)
                if (ht[par] <= time)
                    break
                end
                ht[pos] = ht[par]
                hv[pos] = hv[par]
                pos = par
            end
            ht[pos] = time
            hv[pos] = v
            e = nextEdge[e]
        end
        u = (-1)
        while (top > 0)
            time = ht[0]
            v = hv[0]
            top = (top - 1)
            last = ht[top]
            lastv = hv[top]
            pos = 0
            while (((2 * pos) + 1) < top)
                child = ((2 * pos) + 1)
                if (((child + 1) < top) && (ht[(child + 1)] < ht[child]))
                    child = (child + 1)
                end
                if (ht[child] >= last)
                    break
                end
                ht[pos] = ht[child]
                hv[pos] = hv[child]
                pos = child
            end
            ht[pos] = last
            hv[pos] = lastv
            if (out[v] == (-1))
                need[v] = (need[v] - 1)
                if (need[v] == 0)
                    out[v] = time
                    t = time
                    u = v
                    break
                end
            end
        end
    end
    return out.take(n)
end
