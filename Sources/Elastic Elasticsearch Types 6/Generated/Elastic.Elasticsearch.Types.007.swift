public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesPutIndexTemplateIndexTemplateMapping: Hashable, Sendable, JSON.Coded {
        public var aliases: [String: Elastic.Elasticsearch.IndicesAlias]?
        public var mappings: Elastic.Elasticsearch.MappingTypeMapping?
        public var settings: Elastic.Elasticsearch.IndicesIndexSettings?
        public var lifecycle: Elastic.Elasticsearch.IndicesDataStreamLifecycle?
        public var dataStreamOptions: Elastic.Elasticsearch.IndicesPutIndexTemplateIndexTemplateMapping.DataStreamOptions?

        @inline(never)
        public init(
            aliases: [String: Elastic.Elasticsearch.IndicesAlias]? = nil,
            mappings: Elastic.Elasticsearch.MappingTypeMapping? = nil,
            settings: Elastic.Elasticsearch.IndicesIndexSettings? = nil,
            lifecycle: Elastic.Elasticsearch.IndicesDataStreamLifecycle? = nil,
            dataStreamOptions: Elastic.Elasticsearch.IndicesPutIndexTemplateIndexTemplateMapping.DataStreamOptions? = nil
        ) {
            self.aliases = aliases
            self.mappings = mappings
            self.settings = settings
            self.lifecycle = lifecycle
            self.dataStreamOptions = dataStreamOptions
        }
    }
}

extension Elastic.Elasticsearch.IndicesPutIndexTemplateIndexTemplateMapping.DataStreamOptions {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .indicesDataStreamOptionsTemplate(try Elastic.Elasticsearch.IndicesDataStreamOptionsTemplate.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .indicesDataStreamOptionsTemplate(let value): try Elastic.Elasticsearch.IndicesDataStreamOptionsTemplate.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.IndicesPutIndexTemplateIndexTemplateMapping {
    public enum DataStreamOptions: Hashable, Sendable, JSON.Coded {
        indirect case indicesDataStreamOptionsTemplate(Elastic.Elasticsearch.IndicesDataStreamOptionsTemplate)
        indirect case text(String)
        case other(JSON)
    }
}
