public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlJobConfig: Hashable, Sendable, JSON.Coded {
        public var analysisConfig: Elastic.Elasticsearch.MlAnalysisConfig
        public var dataDescription: Elastic.Elasticsearch.MlDataDescription
        public var allowLazyOpen: Bool?
        public var analysisLimits: Elastic.Elasticsearch.MlAnalysisLimits?
        public var backgroundPersistInterval: Elastic.Elasticsearch.Duration?
        public var customSettings: JSON?
        public var dailyModelSnapshotRetentionAfterDays: Int64?
        public var datafeedConfig: Elastic.Elasticsearch.MlDatafeedConfig?
        public var description: String?
        public var groups: [String]?
        public var jobId: String?
        public var modelPlotConfig: Elastic.Elasticsearch.MlModelPlotConfig?
        public var modelSnapshotRetentionDays: Int64?
        public var renormalizationWindowDays: Int64?
        public var resultsIndexName: String?
        public var resultsRetentionDays: Int64?

        @inline(never)
        public init(
            analysisConfig: Elastic.Elasticsearch.MlAnalysisConfig,
            dataDescription: Elastic.Elasticsearch.MlDataDescription,
            allowLazyOpen: Bool? = nil,
            analysisLimits: Elastic.Elasticsearch.MlAnalysisLimits? = nil,
            backgroundPersistInterval: Elastic.Elasticsearch.Duration? = nil,
            customSettings: JSON? = nil,
            dailyModelSnapshotRetentionAfterDays: Int64? = nil,
            datafeedConfig: Elastic.Elasticsearch.MlDatafeedConfig? = nil,
            description: String? = nil,
            groups: [String]? = nil,
            jobId: String? = nil,
            modelPlotConfig: Elastic.Elasticsearch.MlModelPlotConfig? = nil,
            modelSnapshotRetentionDays: Int64? = nil,
            renormalizationWindowDays: Int64? = nil,
            resultsIndexName: String? = nil,
            resultsRetentionDays: Int64? = nil
        ) {
            self.analysisConfig = analysisConfig
            self.dataDescription = dataDescription
            self.allowLazyOpen = allowLazyOpen
            self.analysisLimits = analysisLimits
            self.backgroundPersistInterval = backgroundPersistInterval
            self.customSettings = customSettings
            self.dailyModelSnapshotRetentionAfterDays = dailyModelSnapshotRetentionAfterDays
            self.datafeedConfig = datafeedConfig
            self.description = description
            self.groups = groups
            self.jobId = jobId
            self.modelPlotConfig = modelPlotConfig
            self.modelSnapshotRetentionDays = modelSnapshotRetentionDays
            self.renormalizationWindowDays = renormalizationWindowDays
            self.resultsIndexName = resultsIndexName
            self.resultsRetentionDays = resultsRetentionDays
        }
    }
}
