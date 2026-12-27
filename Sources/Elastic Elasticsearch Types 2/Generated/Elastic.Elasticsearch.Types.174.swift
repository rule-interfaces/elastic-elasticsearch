public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeAnalyticsStatsDataCounts: Hashable, Sendable, JSON.Coded {
        public var skippedDocsCount: Int64
        public var testDocsCount: Int64
        public var trainingDocsCount: Int64

        public init(skippedDocsCount: Int64, testDocsCount: Int64, trainingDocsCount: Int64) {
            self.skippedDocsCount = skippedDocsCount
            self.testDocsCount = testDocsCount
            self.trainingDocsCount = trainingDocsCount
        }
    }
}
