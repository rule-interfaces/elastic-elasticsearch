public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesHttp: Hashable, Sendable, JSON.Coded {
        public var routes: [String: Elastic.Elasticsearch.NodesHttpRoute]
        public var currentOpen: Int64?
        public var totalOpened: Int64?
        public var clients: [Elastic.Elasticsearch.NodesClient]?

        public init(routes: [String: Elastic.Elasticsearch.NodesHttpRoute], currentOpen: Int64? = nil, totalOpened: Int64? = nil, clients: [Elastic.Elasticsearch.NodesClient]? = nil) {
            self.routes = routes
            self.currentOpen = currentOpen
            self.totalOpened = totalOpened
            self.clients = clients
        }
    }
}
