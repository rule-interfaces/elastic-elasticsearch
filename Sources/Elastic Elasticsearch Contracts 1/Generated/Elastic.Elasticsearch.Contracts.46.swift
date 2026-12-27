public import Elastic_Elasticsearch_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pit: Pit.Interface, Sendable {
        public protocol Interface {
            func delete(_ request: ElasticElasticsearchContracts1.Pit.Request.Delete) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Pit.Reply.Delete
        }
    }
}

extension ElasticElasticsearchContracts1.Pit: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Pit.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_pit"
        HTTP.Body.json(ElasticElasticsearchContracts1.Pit.Request.Delete.self)
    }
}

extension ElasticElasticsearchContracts1.Pit {
    public enum Request {}
}

extension ElasticElasticsearchContracts1.Pit.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension ElasticElasticsearchContracts1.Pit {
    public enum Reply {}
}

extension ElasticElasticsearchContracts1.Pit.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var succeeded: Bool
        public var numFreed: Int64

        public init(succeeded: Bool, numFreed: Int64) {
            self.succeeded = succeeded
            self.numFreed = numFreed
        }
    }
}
