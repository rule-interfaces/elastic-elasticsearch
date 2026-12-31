public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesDataStreamFailureStoreTemplate: Hashable, Sendable, JSON.Coded {
        public var enabled: Elastic.Elasticsearch.IndicesDataStreamFailureStoreTemplate.Enabled?
        public var lifecycle: Elastic.Elasticsearch.IndicesDataStreamFailureStoreTemplate.Lifecycle?

        public init(enabled: Elastic.Elasticsearch.IndicesDataStreamFailureStoreTemplate.Enabled? = nil, lifecycle: Elastic.Elasticsearch.IndicesDataStreamFailureStoreTemplate.Lifecycle? = nil) {
            self.enabled = enabled
            self.lifecycle = lifecycle
        }
    }
}

extension Elastic.Elasticsearch.IndicesDataStreamFailureStoreTemplate.Enabled {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.IndicesDataStreamFailureStoreTemplate.Lifecycle {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .indicesFailureStoreLifecycleTemplate(try Elastic.Elasticsearch.IndicesFailureStoreLifecycleTemplate.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .indicesFailureStoreLifecycleTemplate(let value): try Elastic.Elasticsearch.IndicesFailureStoreLifecycleTemplate.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.IndicesDataStreamFailureStoreTemplate {
    public enum Enabled: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.IndicesDataStreamFailureStoreTemplate {
    public enum Lifecycle: Hashable, Sendable, JSON.Coded {
        indirect case indicesFailureStoreLifecycleTemplate(Elastic.Elasticsearch.IndicesFailureStoreLifecycleTemplate)
        indirect case text(String)
        case other(JSON)
    }
}
