public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityApplicationGlobalUserPrivileges: Hashable, Sendable, JSON.Coded {
        public var manage: Elastic.Elasticsearch.SecurityManageUserPrivileges?

        public init(manage: Elastic.Elasticsearch.SecurityManageUserPrivileges? = nil) {
            self.manage = manage
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityWriteProfileGlobalUserPrivileges: Hashable, Sendable, JSON.Coded {
        public var write: Elastic.Elasticsearch.SecurityManageUserPrivileges?

        public init(write: Elastic.Elasticsearch.SecurityManageUserPrivileges? = nil) {
            self.write = write
        }
    }
}
