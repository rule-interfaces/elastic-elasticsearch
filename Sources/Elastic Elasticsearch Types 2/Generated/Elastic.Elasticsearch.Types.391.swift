public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeInfoDiscover: Hashable, Sendable, JSON.Coded {
        public var seedHosts: Elastic.Elasticsearch.NodesInfoNodeInfoDiscover.SeedHosts?
        public var type: String?
        public var seedProviders: Elastic.Elasticsearch.NodesInfoNodeInfoDiscover.SeedProviders?
        @Rest
        public var additional: [String: JSON]

        public init(
            seedHosts: Elastic.Elasticsearch.NodesInfoNodeInfoDiscover.SeedHosts? = nil,
            type: String? = nil,
            seedProviders: Elastic.Elasticsearch.NodesInfoNodeInfoDiscover.SeedProviders? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.seedHosts = seedHosts
            self.type = type
            self.seedProviders = seedProviders
            self.additional = additional
        }
    }
}

extension Elastic.Elasticsearch.NodesInfoNodeInfoDiscover.SeedHosts {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.NodesInfoNodeInfoDiscover.SeedProviders {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.NodesInfoNodeInfoDiscover {
    public enum SeedHosts: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.NodesInfoNodeInfoDiscover {
    public enum SeedProviders: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case text(String)
        case other(JSON)
    }
}
