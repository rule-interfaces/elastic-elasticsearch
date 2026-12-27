public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAuthenticateToken: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var type: String?
        public var managedBy: Elastic.Elasticsearch.SecurityAuthenticateToken.ManagedBy?

        public init(name: String? = nil, type: String? = nil, managedBy: Elastic.Elasticsearch.SecurityAuthenticateToken.ManagedBy? = nil) {
            self.name = name
            self.type = type
            self.managedBy = managedBy
        }
    }
}

extension Elastic.Elasticsearch.SecurityAuthenticateToken.ManagedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cloud": .cloud
            case "elasticsearch": .elasticsearch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cloud: "cloud"
        case .elasticsearch: "elasticsearch"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.SecurityAuthenticateToken {
    public enum ManagedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cloud
        case elasticsearch
        case other(String)
    }
}
