public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldSizeUsage: Hashable, Sendable, JSON.Coded {
        public var sizeInBytes: Int64
        public var size: Elastic.Elasticsearch.ByteSize?

        public init(sizeInBytes: Int64, size: Elastic.Elasticsearch.ByteSize? = nil) {
            self.sizeInBytes = sizeInBytes
            self.size = size
        }
    }
}
