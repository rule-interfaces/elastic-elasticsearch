public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesHttpRoute: Hashable, Sendable, JSON.Coded {
        public var requests: Elastic.Elasticsearch.NodesHttpRouteRequests
        public var responses: Elastic.Elasticsearch.NodesHttpRouteResponses

        public init(requests: Elastic.Elasticsearch.NodesHttpRouteRequests, responses: Elastic.Elasticsearch.NodesHttpRouteResponses) {
            self.requests = requests
            self.responses = responses
        }
    }
}
