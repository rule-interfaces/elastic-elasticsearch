import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityQueryRoleQueryRole: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var cluster: [Elastic.Elasticsearch.SecurityClusterPrivilege]?
        public var indices: [Elastic.Elasticsearch.SecurityIndicesPrivileges]?
        public var remoteIndices: [Elastic.Elasticsearch.SecurityRemoteIndicesPrivileges]?
        public var remoteCluster: [Elastic.Elasticsearch.SecurityRemoteClusterPrivileges]?
        public var global: Elastic.Elasticsearch.SecurityGlobalPrivilege?
        public var applications: [Elastic.Elasticsearch.SecurityApplicationPrivileges]?
        public var metadata: [String: JSON]?
        public var runAs: [String]?
        public var description: String?
        public var restriction: Elastic.Elasticsearch.SecurityRestriction?
        public var transientMetadata: [String: JSON]?
        @Named("_sort")
        public var sort: [Elastic.Elasticsearch.FieldValue]?

        public init(
            name: String,
            cluster: [Elastic.Elasticsearch.SecurityClusterPrivilege]? = nil,
            indices: [Elastic.Elasticsearch.SecurityIndicesPrivileges]? = nil,
            remoteIndices: [Elastic.Elasticsearch.SecurityRemoteIndicesPrivileges]? = nil,
            remoteCluster: [Elastic.Elasticsearch.SecurityRemoteClusterPrivileges]? = nil,
            global: Elastic.Elasticsearch.SecurityGlobalPrivilege? = nil,
            applications: [Elastic.Elasticsearch.SecurityApplicationPrivileges]? = nil,
            metadata: [String: JSON]? = nil,
            runAs: [String]? = nil,
            description: String? = nil,
            restriction: Elastic.Elasticsearch.SecurityRestriction? = nil,
            transientMetadata: [String: JSON]? = nil,
            sort: [Elastic.Elasticsearch.FieldValue]? = nil
        ) {
            self.name = name
            self.cluster = cluster
            self.indices = indices
            self.remoteIndices = remoteIndices
            self.remoteCluster = remoteCluster
            self.global = global
            self.applications = applications
            self.metadata = metadata
            self.runAs = runAs
            self.description = description
            self.restriction = restriction
            self.transientMetadata = transientMetadata
            self.sort = sort
        }
    }
}
