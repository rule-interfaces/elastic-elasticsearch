public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityHasPrivilegesUserProfilePrivilegesCheck: Hashable, Sendable, JSON.Coded {
        public var application: [Elastic.Elasticsearch.SecurityHasPrivilegesApplicationPrivilegesCheck]?
        public var cluster: [Elastic.Elasticsearch.SecurityClusterPrivilege]?
        public var index: [Elastic.Elasticsearch.SecurityHasPrivilegesIndexPrivilegesCheck]?

        public init(
            application: [Elastic.Elasticsearch.SecurityHasPrivilegesApplicationPrivilegesCheck]? = nil,
            cluster: [Elastic.Elasticsearch.SecurityClusterPrivilege]? = nil,
            index: [Elastic.Elasticsearch.SecurityHasPrivilegesIndexPrivilegesCheck]? = nil
        ) {
            self.application = application
            self.cluster = cluster
            self.index = index
        }
    }
}
