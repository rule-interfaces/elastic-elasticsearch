public import Elastic_Elasticsearch_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts4.License {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BasicStatus: BasicStatus.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.License.BasicStatus.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts4.License.BasicStatus: HTTP.Interface {}

extension ElasticElasticsearchContracts4.License.BasicStatus.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_license/basic_status"
    }
}

extension ElasticElasticsearchContracts4.License.BasicStatus {
    public enum Reply {}
}

extension ElasticElasticsearchContracts4.License.BasicStatus.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var eligibleToStartBasic: Bool

        public init(eligibleToStartBasic: Bool) {
            self.eligibleToStartBasic = eligibleToStartBasic
        }
    }
}
