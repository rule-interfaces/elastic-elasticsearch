public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeInfoXpackSecurityAuthcRealms: Hashable, Sendable, JSON.Coded {
        public var file: [String: Elastic.Elasticsearch.NodesInfoNodeInfoXpackSecurityAuthcRealmsStatus]?
        public var native: [String: Elastic.Elasticsearch.NodesInfoNodeInfoXpackSecurityAuthcRealmsStatus]?
        public var pki: [String: Elastic.Elasticsearch.NodesInfoNodeInfoXpackSecurityAuthcRealmsStatus]?

        public init(
            file: [String: Elastic.Elasticsearch.NodesInfoNodeInfoXpackSecurityAuthcRealmsStatus]? = nil,
            native: [String: Elastic.Elasticsearch.NodesInfoNodeInfoXpackSecurityAuthcRealmsStatus]? = nil,
            pki: [String: Elastic.Elasticsearch.NodesInfoNodeInfoXpackSecurityAuthcRealmsStatus]? = nil
        ) {
            self.file = file
            self.native = native
            self.pki = pki
        }
    }
}
