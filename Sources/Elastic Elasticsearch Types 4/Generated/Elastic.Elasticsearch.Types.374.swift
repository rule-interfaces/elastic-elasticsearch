public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeInfoXpackSecurityAuthc: Hashable, Sendable, JSON.Coded {
        public var realms: Elastic.Elasticsearch.NodesInfoNodeInfoXpackSecurityAuthcRealms?
        public var token: Elastic.Elasticsearch.NodesInfoNodeInfoXpackSecurityAuthcToken?

        public init(realms: Elastic.Elasticsearch.NodesInfoNodeInfoXpackSecurityAuthcRealms? = nil, token: Elastic.Elasticsearch.NodesInfoNodeInfoXpackSecurityAuthcToken? = nil) {
            self.realms = realms
            self.token = token
        }
    }
}
