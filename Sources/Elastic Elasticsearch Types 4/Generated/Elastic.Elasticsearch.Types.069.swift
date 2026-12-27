public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlModelSnapshot: Hashable, Sendable, JSON.Coded {
        public var jobId: String
        public var minVersion: String
        public var retain: Bool
        public var snapshotDocCount: Int64
        public var snapshotId: String
        public var timestamp: Int64
        public var description: String?
        public var latestRecordTimeStamp: Int64?
        public var latestResultTimeStamp: Int64?
        public var modelSizeStats: Elastic.Elasticsearch.MlModelSizeStats?

        public init(
            jobId: String,
            minVersion: String,
            retain: Bool,
            snapshotDocCount: Int64,
            snapshotId: String,
            timestamp: Int64,
            description: String? = nil,
            latestRecordTimeStamp: Int64? = nil,
            latestResultTimeStamp: Int64? = nil,
            modelSizeStats: Elastic.Elasticsearch.MlModelSizeStats? = nil
        ) {
            self.jobId = jobId
            self.minVersion = minVersion
            self.retain = retain
            self.snapshotDocCount = snapshotDocCount
            self.snapshotId = snapshotId
            self.timestamp = timestamp
            self.description = description
            self.latestRecordTimeStamp = latestRecordTimeStamp
            self.latestResultTimeStamp = latestResultTimeStamp
            self.modelSizeStats = modelSizeStats
        }
    }
}
