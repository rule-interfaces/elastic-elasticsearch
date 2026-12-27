public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeInfoXpackSecurity: Hashable, Sendable, JSON.Coded {
        public var enabled: String
        public var http: Elastic.Elasticsearch.NodesInfoNodeInfoXpackSecuritySsl?
        public var transport: Elastic.Elasticsearch.NodesInfoNodeInfoXpackSecuritySsl?
        public var authc: Elastic.Elasticsearch.NodesInfoNodeInfoXpackSecurityAuthc?

        public init(
            enabled: String,
            http: Elastic.Elasticsearch.NodesInfoNodeInfoXpackSecuritySsl? = nil,
            transport: Elastic.Elasticsearch.NodesInfoNodeInfoXpackSecuritySsl? = nil,
            authc: Elastic.Elasticsearch.NodesInfoNodeInfoXpackSecurityAuthc? = nil
        ) {
            self.enabled = enabled
            self.http = http
            self.transport = transport
            self.authc = authc
        }
    }
}
