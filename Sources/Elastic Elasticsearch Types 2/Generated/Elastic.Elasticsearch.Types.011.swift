public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatCircuitBreakerCircuitBreakerRecord: Hashable, Sendable, JSON.Coded {
        public var nodeId: String?
        public var nodeName: String?
        public var breaker: String?
        public var limit: String?
        public var limitBytes: Elastic.Elasticsearch.ByteSize?
        public var estimated: String?
        public var estimatedBytes: Elastic.Elasticsearch.ByteSize?
        public var tripped: String?
        public var overhead: String?

        public init(
            nodeId: String? = nil,
            nodeName: String? = nil,
            breaker: String? = nil,
            limit: String? = nil,
            limitBytes: Elastic.Elasticsearch.ByteSize? = nil,
            estimated: String? = nil,
            estimatedBytes: Elastic.Elasticsearch.ByteSize? = nil,
            tripped: String? = nil,
            overhead: String? = nil
        ) {
            self.nodeId = nodeId
            self.nodeName = nodeName
            self.breaker = breaker
            self.limit = limit
            self.limitBytes = limitBytes
            self.estimated = estimated
            self.estimatedBytes = estimatedBytes
            self.tripped = tripped
            self.overhead = overhead
        }
    }
}
