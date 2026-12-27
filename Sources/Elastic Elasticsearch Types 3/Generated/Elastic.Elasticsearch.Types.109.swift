public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlInfoLimits: Hashable, Sendable, JSON.Coded {
        public var totalMlMemory: Elastic.Elasticsearch.ByteSize
        public var maxSingleMlNodeProcessors: Int64?
        public var totalMlProcessors: Int64?
        public var maxModelMemoryLimit: Elastic.Elasticsearch.ByteSize?
        public var effectiveMaxModelMemoryLimit: Elastic.Elasticsearch.ByteSize?

        public init(
            totalMlMemory: Elastic.Elasticsearch.ByteSize,
            maxSingleMlNodeProcessors: Int64? = nil,
            totalMlProcessors: Int64? = nil,
            maxModelMemoryLimit: Elastic.Elasticsearch.ByteSize? = nil,
            effectiveMaxModelMemoryLimit: Elastic.Elasticsearch.ByteSize? = nil
        ) {
            self.totalMlMemory = totalMlMemory
            self.maxSingleMlNodeProcessors = maxSingleMlNodeProcessors
            self.totalMlProcessors = totalMlProcessors
            self.maxModelMemoryLimit = maxModelMemoryLimit
            self.effectiveMaxModelMemoryLimit = effectiveMaxModelMemoryLimit
        }
    }
}
