public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityCreatedStatus: Hashable, Sendable, JSON.Coded {
        public var created: Bool

        public init(created: Bool) {
            self.created = created
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityGrantApiKeyGrantApiKeyClientAuthentication: Hashable, Sendable, JSON.Coded {
        public let scheme: Elastic.Elasticsearch.SecurityGrantApiKeyGrantApiKeyClientAuthentication.Scheme
        public var value: String

        public init(value: String) {
            self.value = value
            self.scheme = .sharedSecret
        }

        private init(scheme: Elastic.Elasticsearch.SecurityGrantApiKeyGrantApiKeyClientAuthentication.Scheme, value: String) {
            self.scheme = scheme
            self.value = value
        }
    }
}

extension Elastic.Elasticsearch.SecurityGrantApiKeyGrantApiKeyClientAuthentication.Scheme {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.SecurityGrantApiKeyGrantApiKeyClientAuthentication {
    public enum Scheme: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedSecret = "SharedSecret"
    }
}
