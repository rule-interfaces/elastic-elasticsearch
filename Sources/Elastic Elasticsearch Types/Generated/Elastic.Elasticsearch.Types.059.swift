public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAccess: Hashable, Sendable, JSON.Coded {
        public var replication: [Elastic.Elasticsearch.SecurityReplicationAccess]?
        public var search: [Elastic.Elasticsearch.SecuritySearchAccess]?

        public init(replication: [Elastic.Elasticsearch.SecurityReplicationAccess]? = nil, search: [Elastic.Elasticsearch.SecuritySearchAccess]? = nil) {
            self.replication = replication
            self.search = search
        }
    }
}
