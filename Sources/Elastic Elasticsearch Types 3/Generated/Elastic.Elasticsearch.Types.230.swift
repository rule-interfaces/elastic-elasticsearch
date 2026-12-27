public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlGetMemoryStatsJvmStats: Hashable, Sendable, JSON.Coded {
        public var heapMaxInBytes: Int64
        public var javaInferenceInBytes: Int64
        public var javaInferenceMaxInBytes: Int64
        public var heapMax: Elastic.Elasticsearch.ByteSize?
        public var javaInference: Elastic.Elasticsearch.ByteSize?
        public var javaInferenceMax: Elastic.Elasticsearch.ByteSize?

        public init(
            heapMaxInBytes: Int64,
            javaInferenceInBytes: Int64,
            javaInferenceMaxInBytes: Int64,
            heapMax: Elastic.Elasticsearch.ByteSize? = nil,
            javaInference: Elastic.Elasticsearch.ByteSize? = nil,
            javaInferenceMax: Elastic.Elasticsearch.ByteSize? = nil
        ) {
            self.heapMaxInBytes = heapMaxInBytes
            self.javaInferenceInBytes = javaInferenceInBytes
            self.javaInferenceMaxInBytes = javaInferenceMaxInBytes
            self.heapMax = heapMax
            self.javaInference = javaInference
            self.javaInferenceMax = javaInferenceMax
        }
    }
}
