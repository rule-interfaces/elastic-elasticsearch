public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesTransportHistogram: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var lt: Elastic.Elasticsearch.Duration?
        public var ltMillis: Int64?
        public var ge: Elastic.Elasticsearch.Duration?
        public var geMillis: Int64?

        public init(count: Int64? = nil, lt: Elastic.Elasticsearch.Duration? = nil, ltMillis: Int64? = nil, ge: Elastic.Elasticsearch.Duration? = nil, geMillis: Int64? = nil) {
            self.count = count
            self.lt = lt
            self.ltMillis = ltMillis
            self.ge = ge
            self.geMillis = geMillis
        }
    }
}
