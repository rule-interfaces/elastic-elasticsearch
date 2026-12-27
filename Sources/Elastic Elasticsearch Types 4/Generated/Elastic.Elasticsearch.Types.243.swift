public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageSecurityRoles: Hashable, Sendable, JSON.Coded {
        public var native: Elastic.Elasticsearch.XpackUsageSecurityRolesNative
        public var dls: Elastic.Elasticsearch.XpackUsageSecurityRolesDls
        public var file: Elastic.Elasticsearch.XpackUsageSecurityRolesFile

        public init(native: Elastic.Elasticsearch.XpackUsageSecurityRolesNative, dls: Elastic.Elasticsearch.XpackUsageSecurityRolesDls, file: Elastic.Elasticsearch.XpackUsageSecurityRolesFile) {
            self.native = native
            self.dls = dls
            self.file = file
        }
    }
}
