public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FielddataStats: Hashable, Sendable, JSON.Coded {
        public var memorySizeInBytes: Int64
        public var globalOrdinals: Elastic.Elasticsearch.GlobalOrdinalsStats
        public var evictions: Int64?
        public var memorySize: Elastic.Elasticsearch.ByteSize?
        public var fields: [String: Elastic.Elasticsearch.FieldMemoryUsage]?

        public init(
            memorySizeInBytes: Int64,
            globalOrdinals: Elastic.Elasticsearch.GlobalOrdinalsStats,
            evictions: Int64? = nil,
            memorySize: Elastic.Elasticsearch.ByteSize? = nil,
            fields: [String: Elastic.Elasticsearch.FieldMemoryUsage]? = nil
        ) {
            self.memorySizeInBytes = memorySizeInBytes
            self.globalOrdinals = globalOrdinals
            self.evictions = evictions
            self.memorySize = memorySize
            self.fields = fields
        }
    }
}
