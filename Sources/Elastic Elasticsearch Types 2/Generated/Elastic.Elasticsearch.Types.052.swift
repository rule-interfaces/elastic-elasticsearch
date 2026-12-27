public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeAnalyticsMemoryEstimation: Hashable, Sendable, JSON.Coded {
        public var expectedMemoryWithDisk: String
        public var expectedMemoryWithoutDisk: String

        public init(expectedMemoryWithDisk: String, expectedMemoryWithoutDisk: String) {
            self.expectedMemoryWithDisk = expectedMemoryWithDisk
            self.expectedMemoryWithoutDisk = expectedMemoryWithoutDisk
        }
    }
}
