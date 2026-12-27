public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotSnapshotInfo: Hashable, Sendable, JSON.Coded {
        public var dataStreams: [String]
        public var snapshot: String
        public var uuid: String
        public var duration: Elastic.Elasticsearch.Duration?
        public var durationInMillis: Int64?
        public var endTime: Elastic.Elasticsearch.DateTime?
        public var endTimeInMillis: Int64?
        public var failures: [Elastic.Elasticsearch.SnapshotSnapshotShardFailure]?
        public var includeGlobalState: Bool?
        public var indices: [String]?
        public var indexDetails: [String: Elastic.Elasticsearch.SnapshotIndexDetails]?
        public var metadata: [String: JSON]?
        public var reason: String?
        public var repository: String?
        public var shards: Elastic.Elasticsearch.ShardStatistics?
        public var startTime: Elastic.Elasticsearch.DateTime?
        public var startTimeInMillis: Int64?
        public var state: String?
        public var version: String?
        public var versionId: Int64?
        public var featureStates: [Elastic.Elasticsearch.SnapshotInfoFeatureState]?

        public init(
            dataStreams: [String],
            snapshot: String,
            uuid: String,
            duration: Elastic.Elasticsearch.Duration? = nil,
            durationInMillis: Int64? = nil,
            endTime: Elastic.Elasticsearch.DateTime? = nil,
            endTimeInMillis: Int64? = nil,
            failures: [Elastic.Elasticsearch.SnapshotSnapshotShardFailure]? = nil,
            includeGlobalState: Bool? = nil,
            indices: [String]? = nil,
            indexDetails: [String: Elastic.Elasticsearch.SnapshotIndexDetails]? = nil,
            metadata: [String: JSON]? = nil,
            reason: String? = nil,
            repository: String? = nil,
            shards: Elastic.Elasticsearch.ShardStatistics? = nil,
            startTime: Elastic.Elasticsearch.DateTime? = nil,
            startTimeInMillis: Int64? = nil,
            state: String? = nil,
            version: String? = nil,
            versionId: Int64? = nil,
            featureStates: [Elastic.Elasticsearch.SnapshotInfoFeatureState]? = nil
        ) {
            self.dataStreams = dataStreams
            self.snapshot = snapshot
            self.uuid = uuid
            self.duration = duration
            self.durationInMillis = durationInMillis
            self.endTime = endTime
            self.endTimeInMillis = endTimeInMillis
            self.failures = failures
            self.includeGlobalState = includeGlobalState
            self.indices = indices
            self.indexDetails = indexDetails
            self.metadata = metadata
            self.reason = reason
            self.repository = repository
            self.shards = shards
            self.startTime = startTime
            self.startTimeInMillis = startTimeInMillis
            self.state = state
            self.version = version
            self.versionId = versionId
            self.featureStates = featureStates
        }
    }
}
