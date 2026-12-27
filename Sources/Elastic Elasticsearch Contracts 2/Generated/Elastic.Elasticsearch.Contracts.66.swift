public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts2.Ilm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Move: Move.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                index: String,
                _ request: ElasticElasticsearchContracts2.Ilm.Move.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
        }
    }
}

extension ElasticElasticsearchContracts2.Ilm.Move: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Ilm.Move.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ilm/move"
        \.index
        HTTP.Body.json(ElasticElasticsearchContracts2.Ilm.Move.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts2.Ilm.Move {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts2.Ilm.Move.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var currentStep: Elastic.Elasticsearch.IlmMoveToStepStepKey
        public var nextStep: Elastic.Elasticsearch.IlmMoveToStepStepKey

        public init(currentStep: Elastic.Elasticsearch.IlmMoveToStepStepKey, nextStep: Elastic.Elasticsearch.IlmMoveToStepStepKey) {
            self.currentStep = currentStep
            self.nextStep = nextStep
        }
    }
}
