public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoDeprecationIndexing: Hashable, Sendable, JSON.Coded {
        public var enabled: Elastic.Elasticsearch.NodesInfoDeprecationIndexing.Enabled

        public init(enabled: Elastic.Elasticsearch.NodesInfoDeprecationIndexing.Enabled) {
            self.enabled = enabled
        }
    }
}

extension Elastic.Elasticsearch.NodesInfoDeprecationIndexing.Enabled {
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

extension Elastic.Elasticsearch.NodesInfoDeprecationIndexing {
    public enum Enabled: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case text(String)
        case other(JSON)
    }
}
