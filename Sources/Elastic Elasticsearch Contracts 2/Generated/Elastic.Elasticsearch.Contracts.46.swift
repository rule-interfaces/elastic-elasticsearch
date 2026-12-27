public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts2.Query {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Queries: Queries.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Query.Queries.Reply.GetId
            func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Query.Queries.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts2.Query.Queries: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Query.Queries.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_query/queries"
        \.id
    }
}

extension ElasticElasticsearchContracts2.Query.Queries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_query/queries"
    }
}

extension ElasticElasticsearchContracts2.Query.Queries {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Query.Queries.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetId: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var node: String
        public var startTimeMillis: Int64
        public var runningTimeNanos: Int64
        public var query: String
        public var coordinatingNode: String
        public var dataNodes: [String]

        public init(id: Int64, node: String, startTimeMillis: Int64, runningTimeNanos: Int64, query: String, coordinatingNode: String, dataNodes: [String]) {
            self.id = id
            self.node = node
            self.startTimeMillis = startTimeMillis
            self.runningTimeNanos = runningTimeNanos
            self.query = query
            self.coordinatingNode = coordinatingNode
            self.dataNodes = dataNodes
        }
    }
}

extension ElasticElasticsearchContracts2.Query.Queries.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var queries: [String: Elastic.Elasticsearch.EsqlListQueriesBody]

        public init(queries: [String: Elastic.Elasticsearch.EsqlListQueriesBody]) {
            self.queries = queries
        }
    }
}
