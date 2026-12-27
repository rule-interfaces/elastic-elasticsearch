public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityReplicationAccess: Hashable, Sendable, JSON.Coded {
        public var names: Elastic.Elasticsearch.SecurityReplicationAccess.Names
        public var allowRestrictedIndices: Bool?

        public init(names: Elastic.Elasticsearch.SecurityReplicationAccess.Names, allowRestrictedIndices: Bool? = nil) {
            self.names = names
            self.allowRestrictedIndices = allowRestrictedIndices
        }
    }
}

extension Elastic.Elasticsearch.SecurityReplicationAccess.Names {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.SecurityReplicationAccess {
    public enum Names: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
