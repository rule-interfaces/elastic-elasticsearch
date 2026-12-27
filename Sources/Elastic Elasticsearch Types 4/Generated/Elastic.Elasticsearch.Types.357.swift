public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesTransportActionStats: Hashable, Sendable, JSON.Coded {
        public var requests: Elastic.Elasticsearch.NodesTransportActionMessageStats
        public var responses: Elastic.Elasticsearch.NodesTransportActionMessageStats

        public init(requests: Elastic.Elasticsearch.NodesTransportActionMessageStats, responses: Elastic.Elasticsearch.NodesTransportActionMessageStats) {
            self.requests = requests
            self.responses = responses
        }
    }
}
