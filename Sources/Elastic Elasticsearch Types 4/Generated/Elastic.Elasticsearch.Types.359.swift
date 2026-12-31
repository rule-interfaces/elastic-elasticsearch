public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeInfoXpack: Hashable, Sendable, JSON.Coded {
        public var security: Elastic.Elasticsearch.NodesInfoNodeInfoXpackSecurity
        public var license: Elastic.Elasticsearch.NodesInfoNodeInfoXpackLicense?
        public var notification: [String: JSON]?
        public var ml: Elastic.Elasticsearch.NodesInfoNodeInfoXpackMl?

        public init(
            security: Elastic.Elasticsearch.NodesInfoNodeInfoXpackSecurity,
            license: Elastic.Elasticsearch.NodesInfoNodeInfoXpackLicense? = nil,
            notification: [String: JSON]? = nil,
            ml: Elastic.Elasticsearch.NodesInfoNodeInfoXpackMl? = nil
        ) {
            self.security = security
            self.license = license
            self.notification = notification
            self.ml = ml
        }
    }
}
