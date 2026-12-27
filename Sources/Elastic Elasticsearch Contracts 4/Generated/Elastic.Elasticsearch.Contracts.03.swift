public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts4.Inference {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Decision: Decision.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                inferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.Decision.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts4.Inference.Decision.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceDecisionInferenceResult
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.Decision: HTTP.Interface {}

extension ElasticElasticsearchContracts4.Inference.Decision.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_inference/decision"
        \.inferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.Decision.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.Decision.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.Decision {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts4.Inference.Decision.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.Decision.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var input: Elastic.Elasticsearch.InferenceDecisionDecisionInput
        public var taskSettings: Elastic.Elasticsearch.InferenceDecisionDecisionTaskSettings?

        public init(input: Elastic.Elasticsearch.InferenceDecisionDecisionInput, taskSettings: Elastic.Elasticsearch.InferenceDecisionDecisionTaskSettings? = nil) {
            self.input = input
            self.taskSettings = taskSettings
        }
    }
}
