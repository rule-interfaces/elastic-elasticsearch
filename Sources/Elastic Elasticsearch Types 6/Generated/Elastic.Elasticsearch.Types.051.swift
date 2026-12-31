public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityGetRoleRole: Hashable, Sendable, JSON.Coded {
        public var cluster: [Elastic.Elasticsearch.SecurityClusterPrivilege]
        public var indices: [Elastic.Elasticsearch.SecurityGetRoleIndicesPrivilegesRead]
        public var metadata: [String: JSON]
        public var applications: [Elastic.Elasticsearch.SecurityApplicationPrivileges]
        public var remoteIndices: [Elastic.Elasticsearch.SecurityRemoteIndicesPrivileges]?
        public var remoteCluster: [Elastic.Elasticsearch.SecurityRemoteClusterPrivileges]?
        public var description: String?
        public var runAs: [String]?
        public var transientMetadata: [String: JSON]?
        public var roleTemplates: [Elastic.Elasticsearch.SecurityRoleTemplate]?
        public var global: Elastic.Elasticsearch.SecurityGlobalPrivilege?

        public init(
            cluster: [Elastic.Elasticsearch.SecurityClusterPrivilege],
            indices: [Elastic.Elasticsearch.SecurityGetRoleIndicesPrivilegesRead],
            metadata: [String: JSON],
            applications: [Elastic.Elasticsearch.SecurityApplicationPrivileges],
            remoteIndices: [Elastic.Elasticsearch.SecurityRemoteIndicesPrivileges]? = nil,
            remoteCluster: [Elastic.Elasticsearch.SecurityRemoteClusterPrivileges]? = nil,
            description: String? = nil,
            runAs: [String]? = nil,
            transientMetadata: [String: JSON]? = nil,
            roleTemplates: [Elastic.Elasticsearch.SecurityRoleTemplate]? = nil,
            global: Elastic.Elasticsearch.SecurityGlobalPrivilege? = nil
        ) {
            self.cluster = cluster
            self.indices = indices
            self.metadata = metadata
            self.applications = applications
            self.remoteIndices = remoteIndices
            self.remoteCluster = remoteCluster
            self.description = description
            self.runAs = runAs
            self.transientMetadata = transientMetadata
            self.roleTemplates = roleTemplates
            self.global = global
        }
    }
}
