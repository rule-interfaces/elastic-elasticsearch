public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityDelegatePkiAuthenticationRealm: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var domain: String?

        public init(name: String, type: String, domain: String? = nil) {
            self.name = name
            self.type = type
            self.domain = domain
        }
    }
}
