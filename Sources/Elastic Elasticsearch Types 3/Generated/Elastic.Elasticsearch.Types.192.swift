public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesFailureStore: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var indices: [Elastic.Elasticsearch.IndicesDataStreamIndex]
        public var rolloverOnWrite: Bool

        public init(enabled: Bool, indices: [Elastic.Elasticsearch.IndicesDataStreamIndex], rolloverOnWrite: Bool) {
            self.enabled = enabled
            self.indices = indices
            self.rolloverOnWrite = rolloverOnWrite
        }
    }
}
