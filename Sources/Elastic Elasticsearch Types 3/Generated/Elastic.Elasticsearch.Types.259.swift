public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageRealm: Hashable, Sendable, JSON.Coded {
        public var available: Bool
        public var enabled: Bool
        public var name: [String]?
        public var order: [Int64]?
        public var size: [Int64]?
        public var cache: [Elastic.Elasticsearch.XpackUsageRealmCache]?
        public var hasAuthorizationRealms: [Bool]?
        public var hasDefaultUsernamePattern: [Bool]?
        public var hasTruststore: [Bool]?
        public var isAuthenticationDelegated: [Bool]?

        public init(
            available: Bool,
            enabled: Bool,
            name: [String]? = nil,
            order: [Int64]? = nil,
            size: [Int64]? = nil,
            cache: [Elastic.Elasticsearch.XpackUsageRealmCache]? = nil,
            hasAuthorizationRealms: [Bool]? = nil,
            hasDefaultUsernamePattern: [Bool]? = nil,
            hasTruststore: [Bool]? = nil,
            isAuthenticationDelegated: [Bool]? = nil
        ) {
            self.available = available
            self.enabled = enabled
            self.name = name
            self.order = order
            self.size = size
            self.cache = cache
            self.hasAuthorizationRealms = hasAuthorizationRealms
            self.hasDefaultUsernamePattern = hasDefaultUsernamePattern
            self.hasTruststore = hasTruststore
            self.isAuthenticationDelegated = isAuthenticationDelegated
        }
    }
}
