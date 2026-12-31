public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesIndexTemplateSummaryWithRollover: Hashable, Sendable, JSON.Coded {
        public var lifecycle: Elastic.Elasticsearch.IndicesDataStreamLifecycleWithRollover?
        public var aliases: [String: Elastic.Elasticsearch.IndicesAlias]?
        public var mappings: Elastic.Elasticsearch.MappingTypeMapping?
        public var settings: Elastic.Elasticsearch.IndicesIndexSettings?
        public var dataStreamOptions: Elastic.Elasticsearch.IndicesDataStreamOptions?

        @inline(never)
        public init(
            lifecycle: Elastic.Elasticsearch.IndicesDataStreamLifecycleWithRollover? = nil,
            aliases: [String: Elastic.Elasticsearch.IndicesAlias]? = nil,
            mappings: Elastic.Elasticsearch.MappingTypeMapping? = nil,
            settings: Elastic.Elasticsearch.IndicesIndexSettings? = nil,
            dataStreamOptions: Elastic.Elasticsearch.IndicesDataStreamOptions? = nil
        ) {
            self.lifecycle = lifecycle
            self.aliases = aliases
            self.mappings = mappings
            self.settings = settings
            self.dataStreamOptions = dataStreamOptions
        }
    }
}
