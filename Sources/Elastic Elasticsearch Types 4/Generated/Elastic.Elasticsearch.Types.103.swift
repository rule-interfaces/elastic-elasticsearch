public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityGlobalPrivilege: Hashable, Sendable, JSON.Coded {
        public var application: Elastic.Elasticsearch.SecurityApplicationGlobalUserPrivileges?
        public var profile: Elastic.Elasticsearch.SecurityWriteProfileGlobalUserPrivileges?
        public var role: Elastic.Elasticsearch.SecurityManageRolesGlobalUserPrivileges?
        public var dataSource: [Elastic.Elasticsearch.SecurityDataSourcePrivileges]?

        public init(
            application: Elastic.Elasticsearch.SecurityApplicationGlobalUserPrivileges? = nil,
            profile: Elastic.Elasticsearch.SecurityWriteProfileGlobalUserPrivileges? = nil,
            role: Elastic.Elasticsearch.SecurityManageRolesGlobalUserPrivileges? = nil,
            dataSource: [Elastic.Elasticsearch.SecurityDataSourcePrivileges]? = nil
        ) {
            self.application = application
            self.profile = profile
            self.role = role
            self.dataSource = dataSource
        }
    }
}
