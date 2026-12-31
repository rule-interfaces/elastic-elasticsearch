public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesTemplateMapping: Hashable, Sendable, JSON.Coded {
        public var aliases: [String: Elastic.Elasticsearch.IndicesAlias]
        public var indexPatterns: [String]
        public var mappings: Elastic.Elasticsearch.MappingTypeMapping
        public var order: Int64
        public var settings: [String: JSON]
        public var version: Int64?

        public init(
            aliases: [String: Elastic.Elasticsearch.IndicesAlias],
            indexPatterns: [String],
            mappings: Elastic.Elasticsearch.MappingTypeMapping,
            order: Int64,
            settings: [String: JSON],
            version: Int64? = nil
        ) {
            self.aliases = aliases
            self.indexPatterns = indexPatterns
            self.mappings = mappings
            self.order = order
            self.settings = settings
            self.version = version
        }
    }
}
