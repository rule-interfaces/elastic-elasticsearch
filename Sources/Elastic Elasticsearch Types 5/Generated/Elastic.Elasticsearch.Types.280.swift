public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsSignificantStringTermsBucket: Hashable, Sendable, JSON.Coded {
        public var docCount: Int64
        public var score: Double
        public var bgCount: Int64
        public var key: String
        @Rest
        public var additional: [String: Elastic.Elasticsearch.AggregationsAggregate]

        public init(docCount: Int64, score: Double, bgCount: Int64, key: String, additional: [String: Elastic.Elasticsearch.AggregationsAggregate] = [:]) {
            self.docCount = docCount
            self.score = score
            self.bgCount = bgCount
            self.key = key
            self.additional = additional
        }
    }
}
