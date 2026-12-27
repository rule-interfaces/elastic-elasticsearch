public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityRolesStats: Hashable, Sendable, JSON.Coded {
        public var dls: Elastic.Elasticsearch.XpackUsageSecurityRolesDls

        public init(dls: Elastic.Elasticsearch.XpackUsageSecurityRolesDls) {
            self.dls = dls
        }
    }
}
