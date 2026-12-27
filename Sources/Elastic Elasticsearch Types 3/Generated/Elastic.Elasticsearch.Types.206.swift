public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlTrainedModelSizeStats: Hashable, Sendable, JSON.Coded {
        public var modelSizeBytes: Elastic.Elasticsearch.ByteSize
        public var requiredNativeMemoryBytes: Elastic.Elasticsearch.ByteSize
        public var runtimeNativeMemoryBytes: Elastic.Elasticsearch.ByteSize?
        public var peakRuntimeNativeMemoryBytes: Elastic.Elasticsearch.ByteSize?

        public init(
            modelSizeBytes: Elastic.Elasticsearch.ByteSize,
            requiredNativeMemoryBytes: Elastic.Elasticsearch.ByteSize,
            runtimeNativeMemoryBytes: Elastic.Elasticsearch.ByteSize? = nil,
            peakRuntimeNativeMemoryBytes: Elastic.Elasticsearch.ByteSize? = nil
        ) {
            self.modelSizeBytes = modelSizeBytes
            self.requiredNativeMemoryBytes = requiredNativeMemoryBytes
            self.runtimeNativeMemoryBytes = runtimeNativeMemoryBytes
            self.peakRuntimeNativeMemoryBytes = peakRuntimeNativeMemoryBytes
        }
    }
}
