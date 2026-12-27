public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextStructureFieldStat: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var cardinality: Int64
        public var topHits: [Elastic.Elasticsearch.TextStructureTopHit]
        public var meanValue: Int64?
        public var medianValue: Int64?
        public var maxValue: Int64?
        public var minValue: Int64?
        public var earliest: String?
        public var latest: String?

        public init(
            count: Int64,
            cardinality: Int64,
            topHits: [Elastic.Elasticsearch.TextStructureTopHit],
            meanValue: Int64? = nil,
            medianValue: Int64? = nil,
            maxValue: Int64? = nil,
            minValue: Int64? = nil,
            earliest: String? = nil,
            latest: String? = nil
        ) {
            self.count = count
            self.cardinality = cardinality
            self.topHits = topHits
            self.meanValue = meanValue
            self.medianValue = medianValue
            self.maxValue = maxValue
            self.minValue = minValue
            self.earliest = earliest
            self.latest = latest
        }
    }
}
