public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldMemoryUsage: Hashable, Sendable, JSON.Coded {
        public var memorySizeInBytes: Int64
        public var memorySize: Elastic.Elasticsearch.ByteSize?

        public init(memorySizeInBytes: Int64, memorySize: Elastic.Elasticsearch.ByteSize? = nil) {
            self.memorySizeInBytes = memorySizeInBytes
            self.memorySize = memorySize
        }
    }
}
