public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityManageRolesPrivileges: Hashable, Sendable, JSON.Coded {
        public var indices: [Elastic.Elasticsearch.SecurityManageRolesIndexPermissions]

        public init(indices: [Elastic.Elasticsearch.SecurityManageRolesIndexPermissions]) {
            self.indices = indices
        }
    }
}
