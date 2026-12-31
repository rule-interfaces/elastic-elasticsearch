public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageSecurityRolesDls: Hashable, Sendable, JSON.Coded {
        public var bitSetCache: Elastic.Elasticsearch.XpackUsageSecurityRolesDlsBitSetCache

        public init(bitSetCache: Elastic.Elasticsearch.XpackUsageSecurityRolesDlsBitSetCache) {
            self.bitSetCache = bitSetCache
        }
    }
}
