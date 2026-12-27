public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesTransportMessageSizeHistogramBucket: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var ge: Elastic.Elasticsearch.ByteSize?
        public var geBytes: Int64?
        public var lt: Elastic.Elasticsearch.ByteSize?
        public var ltBytes: Int64?

        public init(count: Int64, ge: Elastic.Elasticsearch.ByteSize? = nil, geBytes: Int64? = nil, lt: Elastic.Elasticsearch.ByteSize? = nil, ltBytes: Int64? = nil) {
            self.count = count
            self.ge = ge
            self.geBytes = geBytes
            self.lt = lt
            self.ltBytes = ltBytes
        }
    }
}
