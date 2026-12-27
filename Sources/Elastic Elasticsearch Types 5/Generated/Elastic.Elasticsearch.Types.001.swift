import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AsyncSearchStatusStatusResponseBase: Hashable, Sendable, JSON.Coded {
        public var isPartial: Bool
        public var isRunning: Bool
        public var expirationTimeInMillis: Int64
        public var startTimeInMillis: Int64
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics
        public var id: String?
        public var expirationTime: Elastic.Elasticsearch.DateTime?
        public var startTime: Elastic.Elasticsearch.DateTime?
        public var completionTime: Elastic.Elasticsearch.DateTime?
        public var completionTimeInMillis: Int64?
        public var error: Elastic.Elasticsearch.ErrorCause?
        @Named("_clusters")
        public var clusters: Elastic.Elasticsearch.ClusterStatistics?
        public var completionStatus: Int64?

        public init(
            isPartial: Bool,
            isRunning: Bool,
            expirationTimeInMillis: Int64,
            startTimeInMillis: Int64,
            shards: Elastic.Elasticsearch.ShardStatistics,
            id: String? = nil,
            expirationTime: Elastic.Elasticsearch.DateTime? = nil,
            startTime: Elastic.Elasticsearch.DateTime? = nil,
            completionTime: Elastic.Elasticsearch.DateTime? = nil,
            completionTimeInMillis: Int64? = nil,
            error: Elastic.Elasticsearch.ErrorCause? = nil,
            clusters: Elastic.Elasticsearch.ClusterStatistics? = nil,
            completionStatus: Int64? = nil
        ) {
            self.isPartial = isPartial
            self.isRunning = isRunning
            self.expirationTimeInMillis = expirationTimeInMillis
            self.startTimeInMillis = startTimeInMillis
            self.shards = shards
            self.id = id
            self.expirationTime = expirationTime
            self.startTime = startTime
            self.completionTime = completionTime
            self.completionTimeInMillis = completionTimeInMillis
            self.error = error
            self.clusters = clusters
            self.completionStatus = completionStatus
        }
    }
}
