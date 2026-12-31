public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesSimulateTemplateTemplate: Hashable, Sendable, JSON.Coded {
        public var aliases: [String: Elastic.Elasticsearch.IndicesAlias]
        public var mappings: Elastic.Elasticsearch.MappingTypeMapping
        public var settings: Elastic.Elasticsearch.IndicesIndexSettings

        @inline(never)
        public init(aliases: [String: Elastic.Elasticsearch.IndicesAlias], mappings: Elastic.Elasticsearch.MappingTypeMapping, settings: Elastic.Elasticsearch.IndicesIndexSettings) {
            self.aliases = aliases
            self.mappings = mappings
            self.settings = settings
        }
    }
}
