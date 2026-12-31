public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlInfoAnomalyDetectors: Hashable, Sendable, JSON.Coded {
        public var categorizationAnalyzer: Elastic.Elasticsearch.MlCategorizationAnalyzer
        public var categorizationExamplesLimit: Int64
        public var modelMemoryLimit: String
        public var modelSnapshotRetentionDays: Int64
        public var dailyModelSnapshotRetentionAfterDays: Int64

        public init(
            categorizationAnalyzer: Elastic.Elasticsearch.MlCategorizationAnalyzer,
            categorizationExamplesLimit: Int64,
            modelMemoryLimit: String,
            modelSnapshotRetentionDays: Int64,
            dailyModelSnapshotRetentionAfterDays: Int64
        ) {
            self.categorizationAnalyzer = categorizationAnalyzer
            self.categorizationExamplesLimit = categorizationExamplesLimit
            self.modelMemoryLimit = modelMemoryLimit
            self.modelSnapshotRetentionDays = modelSnapshotRetentionDays
            self.dailyModelSnapshotRetentionAfterDays = dailyModelSnapshotRetentionAfterDays
        }
    }
}
