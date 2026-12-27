public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesGarbageCollectorTotal: Hashable, Sendable, JSON.Coded {
        public var collectionCount: Int64?
        public var collectionTime: String?
        public var collectionTimeInMillis: Int64?

        public init(collectionCount: Int64? = nil, collectionTime: String? = nil, collectionTimeInMillis: Int64? = nil) {
            self.collectionCount = collectionCount
            self.collectionTime = collectionTime
            self.collectionTimeInMillis = collectionTimeInMillis
        }
    }
}
