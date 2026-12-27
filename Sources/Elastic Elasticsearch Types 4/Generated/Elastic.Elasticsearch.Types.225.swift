public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityManageRolesGlobalUserPrivileges: Hashable, Sendable, JSON.Coded {
        public var manage: Elastic.Elasticsearch.SecurityManageRolesPrivileges?

        public init(manage: Elastic.Elasticsearch.SecurityManageRolesPrivileges? = nil) {
            self.manage = manage
        }
    }
}
