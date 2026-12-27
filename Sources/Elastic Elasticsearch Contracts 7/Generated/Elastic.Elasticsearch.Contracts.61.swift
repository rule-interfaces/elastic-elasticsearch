public import Elastic_Elasticsearch_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts7.Sql {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Close: Close.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: ElasticElasticsearchContracts7.Sql.Close.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Sql.Close.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts7.Sql.Close: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Sql.Close.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_sql/close"
        HTTP.Body.json(ElasticElasticsearchContracts7.Sql.Close.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts7.Sql.Close {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts7.Sql.Close.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var cursor: String

        public init(cursor: String) {
            self.cursor = cursor
        }
    }
}

extension ElasticElasticsearchContracts7.Sql.Close {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Sql.Close.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var succeeded: Bool

        public init(succeeded: Bool) {
            self.succeeded = succeeded
        }
    }
}
