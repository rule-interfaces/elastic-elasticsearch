public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts7.Security.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Privileges: Privileges.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.User.Privileges.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.Privileges: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.User.Privileges.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_security/user/_privileges"
    }
}

extension ElasticElasticsearchContracts7.Security.User.Privileges {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.User.Privileges.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var applications: [Elastic.Elasticsearch.SecurityApplicationPrivileges]
        public var cluster: [String]
        public var global: [Elastic.Elasticsearch.SecurityGlobalPrivilege]
        public var indices: [Elastic.Elasticsearch.SecurityUserIndicesPrivileges]
        public var runAs: [String]
        public var remoteCluster: [Elastic.Elasticsearch.SecurityRemoteClusterPrivileges]?
        public var remoteIndices: [Elastic.Elasticsearch.SecurityRemoteUserIndicesPrivileges]?

        public init(
            applications: [Elastic.Elasticsearch.SecurityApplicationPrivileges],
            cluster: [String],
            global: [Elastic.Elasticsearch.SecurityGlobalPrivilege],
            indices: [Elastic.Elasticsearch.SecurityUserIndicesPrivileges],
            runAs: [String],
            remoteCluster: [Elastic.Elasticsearch.SecurityRemoteClusterPrivileges]? = nil,
            remoteIndices: [Elastic.Elasticsearch.SecurityRemoteUserIndicesPrivileges]? = nil
        ) {
            self.applications = applications
            self.cluster = cluster
            self.global = global
            self.indices = indices
            self.runAs = runAs
            self.remoteCluster = remoteCluster
            self.remoteIndices = remoteIndices
        }
    }
}
