import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageSecurity: Hashable, Sendable, JSON.Coded {
        public var available: Bool
        public var enabled: Bool
        public var apiKeyService: Elastic.Elasticsearch.XpackUsageFeatureToggle
        public var anonymous: Elastic.Elasticsearch.XpackUsageFeatureToggle
        public var audit: Elastic.Elasticsearch.XpackUsageAudit
        @Named("fips_140")
        public var fips140: Elastic.Elasticsearch.XpackUsageFeatureToggle
        public var ipfilter: Elastic.Elasticsearch.XpackUsageIpFilter
        public var realms: [String: Elastic.Elasticsearch.XpackUsageRealm]
        public var roleMapping: [String: Elastic.Elasticsearch.XpackUsageRoleMapping]
        public var roles: Elastic.Elasticsearch.XpackUsageSecurityRoles
        public var ssl: Elastic.Elasticsearch.XpackUsageSsl
        public var tokenService: Elastic.Elasticsearch.XpackUsageFeatureToggle
        public var operatorPrivileges: Elastic.Elasticsearch.XpackUsageBase
        public var systemKey: Elastic.Elasticsearch.XpackUsageFeatureToggle?

        public init(
            available: Bool,
            enabled: Bool,
            apiKeyService: Elastic.Elasticsearch.XpackUsageFeatureToggle,
            anonymous: Elastic.Elasticsearch.XpackUsageFeatureToggle,
            audit: Elastic.Elasticsearch.XpackUsageAudit,
            fips140: Elastic.Elasticsearch.XpackUsageFeatureToggle,
            ipfilter: Elastic.Elasticsearch.XpackUsageIpFilter,
            realms: [String: Elastic.Elasticsearch.XpackUsageRealm],
            roleMapping: [String: Elastic.Elasticsearch.XpackUsageRoleMapping],
            roles: Elastic.Elasticsearch.XpackUsageSecurityRoles,
            ssl: Elastic.Elasticsearch.XpackUsageSsl,
            tokenService: Elastic.Elasticsearch.XpackUsageFeatureToggle,
            operatorPrivileges: Elastic.Elasticsearch.XpackUsageBase,
            systemKey: Elastic.Elasticsearch.XpackUsageFeatureToggle? = nil
        ) {
            self.available = available
            self.enabled = enabled
            self.apiKeyService = apiKeyService
            self.anonymous = anonymous
            self.audit = audit
            self.fips140 = fips140
            self.ipfilter = ipfilter
            self.realms = realms
            self.roleMapping = roleMapping
            self.roles = roles
            self.ssl = ssl
            self.tokenService = tokenService
            self.operatorPrivileges = operatorPrivileges
            self.systemKey = systemKey
        }
    }
}
