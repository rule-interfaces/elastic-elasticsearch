public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesGetDataStreamMappingsDataStreamMappings: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var mappings: Elastic.Elasticsearch.MappingTypeMapping
        public var effectiveMappings: Elastic.Elasticsearch.MappingTypeMapping

        @inline(never)
        public init(name: String, mappings: Elastic.Elasticsearch.MappingTypeMapping, effectiveMappings: Elastic.Elasticsearch.MappingTypeMapping) {
            self.name = name
            self.mappings = mappings
            self.effectiveMappings = effectiveMappings
        }
    }
}
