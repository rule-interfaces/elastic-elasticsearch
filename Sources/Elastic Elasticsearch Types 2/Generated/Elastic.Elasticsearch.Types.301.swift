public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesBreaker: Hashable, Sendable, JSON.Coded {
        public var estimatedSize: String?
        public var estimatedSizeInBytes: Int64?
        public var limitSize: String?
        public var limitSizeInBytes: Int64?
        public var overhead: Double?
        public var tripped: Double?

        public init(estimatedSize: String? = nil, estimatedSizeInBytes: Int64? = nil, limitSize: String? = nil, limitSizeInBytes: Int64? = nil, overhead: Double? = nil, tripped: Double? = nil) {
            self.estimatedSize = estimatedSize
            self.estimatedSizeInBytes = estimatedSizeInBytes
            self.limitSize = limitSize
            self.limitSizeInBytes = limitSizeInBytes
            self.overhead = overhead
            self.tripped = tripped
        }
    }
}
