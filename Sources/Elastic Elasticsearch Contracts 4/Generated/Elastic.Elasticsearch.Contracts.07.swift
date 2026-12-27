public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts4.Inference {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct All: All.Interface, Sendable {
        public protocol Interface {
            func get(taskType: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Inference.All.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.All: HTTP.Interface {}

extension ElasticElasticsearchContracts4.Inference.All.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_inference"
        \.taskType
        "_all"
    }
}

extension ElasticElasticsearchContracts4.Inference.All {
    public enum Reply {}
}

extension ElasticElasticsearchContracts4.Inference.All.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var endpoints: [Elastic.Elasticsearch.InferenceInferenceEndpointInfo]

        public init(endpoints: [Elastic.Elasticsearch.InferenceInferenceEndpointInfo]) {
            self.endpoints = endpoints
        }
    }
}
