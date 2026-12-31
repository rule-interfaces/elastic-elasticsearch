public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesPutDataStreamMappingsUpdatedDataStreamMappings: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var appliedToDataStream: Bool
        public var error: String?
        public var mappings: Elastic.Elasticsearch.MappingTypeMapping?
        public var effectiveMappings: Elastic.Elasticsearch.MappingTypeMapping?

        @inline(never)
        public init(
            name: String,
            appliedToDataStream: Bool,
            error: String? = nil,
            mappings: Elastic.Elasticsearch.MappingTypeMapping? = nil,
            effectiveMappings: Elastic.Elasticsearch.MappingTypeMapping? = nil
        ) {
            self.name = name
            self.appliedToDataStream = appliedToDataStream
            self.error = error
            self.mappings = mappings
            self.effectiveMappings = effectiveMappings
        }
    }
}
