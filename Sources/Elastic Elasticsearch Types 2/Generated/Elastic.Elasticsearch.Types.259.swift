public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsFieldTypesMappings: Hashable, Sendable, JSON.Coded {
        public var fieldTypes: [Elastic.Elasticsearch.ClusterStatsFieldTypes]
        public var runtimeFieldTypes: [Elastic.Elasticsearch.ClusterStatsRuntimeFieldTypes]
        public var sourceModes: [String: Int64]
        public var totalFieldCount: Int64?
        public var totalDeduplicatedFieldCount: Int64?
        public var totalDeduplicatedMappingSize: Elastic.Elasticsearch.ByteSize?
        public var totalDeduplicatedMappingSizeInBytes: Int64?

        public init(
            fieldTypes: [Elastic.Elasticsearch.ClusterStatsFieldTypes],
            runtimeFieldTypes: [Elastic.Elasticsearch.ClusterStatsRuntimeFieldTypes],
            sourceModes: [String: Int64],
            totalFieldCount: Int64? = nil,
            totalDeduplicatedFieldCount: Int64? = nil,
            totalDeduplicatedMappingSize: Elastic.Elasticsearch.ByteSize? = nil,
            totalDeduplicatedMappingSizeInBytes: Int64? = nil
        ) {
            self.fieldTypes = fieldTypes
            self.runtimeFieldTypes = runtimeFieldTypes
            self.sourceModes = sourceModes
            self.totalFieldCount = totalFieldCount
            self.totalDeduplicatedFieldCount = totalDeduplicatedFieldCount
            self.totalDeduplicatedMappingSize = totalDeduplicatedMappingSize
            self.totalDeduplicatedMappingSizeInBytes = totalDeduplicatedMappingSizeInBytes
        }
    }
}
