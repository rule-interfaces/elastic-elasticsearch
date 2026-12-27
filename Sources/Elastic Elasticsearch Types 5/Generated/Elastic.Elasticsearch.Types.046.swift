public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsFrequentItemSetsAggregation: Hashable, Sendable, JSON.Coded {
        public var fields: [Elastic.Elasticsearch.AggregationsFrequentItemSetsField]
        public var minimumSetSize: Int64?
        public var minimumSupport: Double?
        public var size: Int64?
        public var filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?

        public init(
            fields: [Elastic.Elasticsearch.AggregationsFrequentItemSetsField],
            minimumSetSize: Int64? = nil,
            minimumSupport: Double? = nil,
            size: Int64? = nil,
            filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil
        ) {
            self.fields = fields
            self.minimumSetSize = minimumSetSize
            self.minimumSupport = minimumSupport
            self.size = size
            self.filter = filter
        }
    }
}
