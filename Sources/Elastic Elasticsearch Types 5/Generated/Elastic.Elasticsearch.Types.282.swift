public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsFrequentItemSetsBucket: Hashable, Sendable, JSON.Coded {
        public var docCount: Int64
        public var key: [String: [String]]
        public var support: Double
        @Rest
        public var additional: [String: Elastic.Elasticsearch.AggregationsAggregate]

        public init(docCount: Int64, key: [String: [String]], support: Double, additional: [String: Elastic.Elasticsearch.AggregationsAggregate] = [:]) {
            self.docCount = docCount
            self.key = key
            self.support = support
            self.additional = additional
        }
    }
}
