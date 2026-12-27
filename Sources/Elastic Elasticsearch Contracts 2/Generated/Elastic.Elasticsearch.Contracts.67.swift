public import Elastic_Elasticsearch_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts2.Ilm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Remove: Remove.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(index: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Ilm.Remove.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts2.Ilm.Remove: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Ilm.Remove.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_create_from/{}/{}", "_inference/{}/{}", "_scripts/{}/{}", "_snapshot/{}/{}")
        \.index
        "_ilm/remove"
    }
}

extension ElasticElasticsearchContracts2.Ilm.Remove {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Ilm.Remove.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var failedIndexes: [String]
        public var hasFailures: Bool

        public init(failedIndexes: [String], hasFailures: Bool) {
            self.failedIndexes = failedIndexes
            self.hasFailures = hasFailures
        }
    }
}
