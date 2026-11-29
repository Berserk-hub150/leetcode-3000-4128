class Solution(object):
    def aggregateTimeSeries(self, series1, series2):
        i = j = 0
        result = []
        while i < len(series1) and j < len(series2):
            t, v = series1[i]
            u, w = series2[j]
            result.append([min(t, u), v + w])
            if t <= u:
                i += 1
            if u <= t:
                j += 1
        return result + series1[i:] + series2[j:]
