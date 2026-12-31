import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterComponentTemplateSummary: Hashable, Sendable, JSON.Coded {
        @Named("_meta")
        public var meta: [String: JSON]?
        public var version: Int64?
        public var settings: [String: Elastic.Elasticsearch.IndicesIndexSettings]?
        public var mappings: Elastic.Elasticsearch.MappingTypeMapping?
        public var aliases: [String: Elastic.Elasticsearch.IndicesAliasDefinition]?
        public var lifecycle: Elastic.Elasticsearch.IndicesDataStreamLifecycle?
        public var dataStreamOptions: Elastic.Elasticsearch.IndicesDataStreamOptions?

        public init(
            meta: [String: JSON]? = nil,
            version: Int64? = nil,
            settings: [String: Elastic.Elasticsearch.IndicesIndexSettings]? = nil,
            mappings: Elastic.Elasticsearch.MappingTypeMapping? = nil,
            aliases: [String: Elastic.Elasticsearch.IndicesAliasDefinition]? = nil,
            lifecycle: Elastic.Elasticsearch.IndicesDataStreamLifecycle? = nil,
            dataStreamOptions: Elastic.Elasticsearch.IndicesDataStreamOptions? = nil
        ) {
            self.meta = meta
            self.version = version
            self.settings = settings
            self.mappings = mappings
            self.aliases = aliases
            self.lifecycle = lifecycle
            self.dataStreamOptions = dataStreamOptions
        }
    }
}
