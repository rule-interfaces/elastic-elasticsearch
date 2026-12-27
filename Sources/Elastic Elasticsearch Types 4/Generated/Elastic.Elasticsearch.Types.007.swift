public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatSnapshotsSnapshotsRecord: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var repository: String?
        public var status: String?
        public var startEpoch: Elastic.Elasticsearch.StringifiedEpochTimeUnitSeconds?
        public var startTime: Elastic.Elasticsearch.WatcherScheduleTimeOfDay?
        public var endEpoch: Elastic.Elasticsearch.StringifiedEpochTimeUnitSeconds?
        public var endTime: String?
        public var duration: Elastic.Elasticsearch.Duration?
        public var indices: String?
        public var successfulShards: String?
        public var failedShards: String?
        public var totalShards: String?
        public var reason: String?

        public init(
            id: String? = nil,
            repository: String? = nil,
            status: String? = nil,
            startEpoch: Elastic.Elasticsearch.StringifiedEpochTimeUnitSeconds? = nil,
            startTime: Elastic.Elasticsearch.WatcherScheduleTimeOfDay? = nil,
            endEpoch: Elastic.Elasticsearch.StringifiedEpochTimeUnitSeconds? = nil,
            endTime: String? = nil,
            duration: Elastic.Elasticsearch.Duration? = nil,
            indices: String? = nil,
            successfulShards: String? = nil,
            failedShards: String? = nil,
            totalShards: String? = nil,
            reason: String? = nil
        ) {
            self.id = id
            self.repository = repository
            self.status = status
            self.startEpoch = startEpoch
            self.startTime = startTime
            self.endEpoch = endEpoch
            self.endTime = endTime
            self.duration = duration
            self.indices = indices
            self.successfulShards = successfulShards
            self.failedShards = failedShards
            self.totalShards = totalShards
            self.reason = reason
        }
    }
}
