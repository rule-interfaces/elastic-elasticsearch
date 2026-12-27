import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityGetServiceCredentialsNodesCredentials: Hashable, Sendable, JSON.Coded {
        @Named("_nodes")
        public var nodes: Elastic.Elasticsearch.NodeStatistics
        public var fileTokens: [String: Elastic.Elasticsearch.SecurityGetServiceCredentialsNodesCredentialsFileToken]

        public init(nodes: Elastic.Elasticsearch.NodeStatistics, fileTokens: [String: Elastic.Elasticsearch.SecurityGetServiceCredentialsNodesCredentialsFileToken]) {
            self.nodes = nodes
            self.fileTokens = fileTokens
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityNodeSecurityStats: Hashable, Sendable, JSON.Coded {
        public var roles: Elastic.Elasticsearch.SecurityRolesStats

        public init(roles: Elastic.Elasticsearch.SecurityRolesStats) {
            self.roles = roles
        }
    }
}
