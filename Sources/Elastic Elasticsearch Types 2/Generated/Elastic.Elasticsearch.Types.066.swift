public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAuthenticateAuthenticateApiKey: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var managedBy: Elastic.Elasticsearch.SecurityAuthenticateAuthenticateApiKey.ManagedBy
        public var name: String?
        public var `internal`: Bool?

        public init(id: String, managedBy: Elastic.Elasticsearch.SecurityAuthenticateAuthenticateApiKey.ManagedBy, name: String? = nil, internal: Bool? = nil) {
            self.id = id
            self.managedBy = managedBy
            self.name = name
            self.`internal` = `internal`
        }
    }
}

extension Elastic.Elasticsearch.SecurityAuthenticateAuthenticateApiKey.ManagedBy {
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

extension Elastic.Elasticsearch.SecurityAuthenticateAuthenticateApiKey {
    public enum ManagedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cloud
        case elasticsearch
        case other(String)
    }
}
