public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlJob: Hashable, Sendable, JSON.Coded {
        public var allowLazyOpen: Bool
        public var analysisConfig: Elastic.Elasticsearch.MlAnalysisConfig
        public var dataDescription: Elastic.Elasticsearch.MlDataDescription
        public var jobId: String
        public var modelSnapshotRetentionDays: Int64
        public var resultsIndexName: String
        public var analysisLimits: Elastic.Elasticsearch.MlAnalysisLimits?
        public var backgroundPersistInterval: Elastic.Elasticsearch.Duration?
        public var blocked: Elastic.Elasticsearch.MlJobBlocked?
        public var createTime: Elastic.Elasticsearch.DateTime?
        public var customSettings: JSON?
        public var dailyModelSnapshotRetentionAfterDays: Int64?
        public var datafeedConfig: Elastic.Elasticsearch.MlDatafeed?
        public var deleting: Bool?
        public var description: String?
        public var finishedTime: Elastic.Elasticsearch.DateTime?
        public var groups: [String]?
        public var jobType: String?
        public var jobVersion: String?
        public var modelPlotConfig: Elastic.Elasticsearch.MlModelPlotConfig?
        public var modelSnapshotId: String?
        public var renormalizationWindowDays: Int64?
        public var resultsRetentionDays: Int64?

        @inline(never)
        public init(
            allowLazyOpen: Bool,
            analysisConfig: Elastic.Elasticsearch.MlAnalysisConfig,
            dataDescription: Elastic.Elasticsearch.MlDataDescription,
            jobId: String,
            modelSnapshotRetentionDays: Int64,
            resultsIndexName: String,
            analysisLimits: Elastic.Elasticsearch.MlAnalysisLimits? = nil,
            backgroundPersistInterval: Elastic.Elasticsearch.Duration? = nil,
            blocked: Elastic.Elasticsearch.MlJobBlocked? = nil,
            createTime: Elastic.Elasticsearch.DateTime? = nil,
            customSettings: JSON? = nil,
            dailyModelSnapshotRetentionAfterDays: Int64? = nil,
            datafeedConfig: Elastic.Elasticsearch.MlDatafeed? = nil,
            deleting: Bool? = nil,
            description: String? = nil,
            finishedTime: Elastic.Elasticsearch.DateTime? = nil,
            groups: [String]? = nil,
            jobType: String? = nil,
            jobVersion: String? = nil,
            modelPlotConfig: Elastic.Elasticsearch.MlModelPlotConfig? = nil,
            modelSnapshotId: String? = nil,
            renormalizationWindowDays: Int64? = nil,
            resultsRetentionDays: Int64? = nil
        ) {
            self.allowLazyOpen = allowLazyOpen
            self.analysisConfig = analysisConfig
            self.dataDescription = dataDescription
            self.jobId = jobId
            self.modelSnapshotRetentionDays = modelSnapshotRetentionDays
            self.resultsIndexName = resultsIndexName
            self.analysisLimits = analysisLimits
            self.backgroundPersistInterval = backgroundPersistInterval
            self.blocked = blocked
            self.createTime = createTime
            self.customSettings = customSettings
            self.dailyModelSnapshotRetentionAfterDays = dailyModelSnapshotRetentionAfterDays
            self.datafeedConfig = datafeedConfig
            self.deleting = deleting
            self.description = description
            self.finishedTime = finishedTime
            self.groups = groups
            self.jobType = jobType
            self.jobVersion = jobVersion
            self.modelPlotConfig = modelPlotConfig
            self.modelSnapshotId = modelSnapshotId
            self.renormalizationWindowDays = renormalizationWindowDays
            self.resultsRetentionDays = resultsRetentionDays
        }
    }
}
