public import Elastic_Elasticsearch_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Cache {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clear: Clear.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(modelId: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Cache.Clear.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Cache.Clear: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Cache.Clear.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/trained_models"
        \.modelId
        "deployment/cache/_clear"
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Cache.Clear {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Cache.Clear.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var cleared: Bool

        public init(cleared: Bool) {
            self.cleared = cleared
        }
    }
}
