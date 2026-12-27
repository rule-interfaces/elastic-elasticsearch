public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageAnalyticsStatistics: Hashable, Sendable, JSON.Coded {
        public var boxplotUsage: Int64
        public var cumulativeCardinalityUsage: Int64
        public var stringStatsUsage: Int64
        public var topMetricsUsage: Int64
        public var tTestUsage: Int64
        public var movingPercentilesUsage: Int64
        public var normalizeUsage: Int64
        public var rateUsage: Int64
        public var multiTermsUsage: Int64?

        public init(
            boxplotUsage: Int64,
            cumulativeCardinalityUsage: Int64,
            stringStatsUsage: Int64,
            topMetricsUsage: Int64,
            tTestUsage: Int64,
            movingPercentilesUsage: Int64,
            normalizeUsage: Int64,
            rateUsage: Int64,
            multiTermsUsage: Int64? = nil
        ) {
            self.boxplotUsage = boxplotUsage
            self.cumulativeCardinalityUsage = cumulativeCardinalityUsage
            self.stringStatsUsage = stringStatsUsage
            self.topMetricsUsage = topMetricsUsage
            self.tTestUsage = tTestUsage
            self.movingPercentilesUsage = movingPercentilesUsage
            self.normalizeUsage = normalizeUsage
            self.rateUsage = rateUsage
            self.multiTermsUsage = multiTermsUsage
        }
    }
}
