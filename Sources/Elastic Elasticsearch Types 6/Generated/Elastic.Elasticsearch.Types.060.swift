public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityRoleMapping: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var metadata: [String: JSON]
        public var rules: Elastic.Elasticsearch.SecurityRoleMappingRule
        public var roles: [String]?
        public var roleTemplates: [Elastic.Elasticsearch.SecurityRoleTemplate]?

        public init(
            enabled: Bool,
            metadata: [String: JSON],
            rules: Elastic.Elasticsearch.SecurityRoleMappingRule,
            roles: [String]? = nil,
            roleTemplates: [Elastic.Elasticsearch.SecurityRoleTemplate]? = nil
        ) {
            self.enabled = enabled
            self.metadata = metadata
            self.rules = rules
            self.roles = roles
            self.roleTemplates = roleTemplates
        }
    }
}
