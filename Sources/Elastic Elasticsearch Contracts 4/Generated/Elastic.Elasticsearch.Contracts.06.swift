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
    public struct EmbeddingValue: EmbeddingValue.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                inferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.EmbeddingValue.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts4.Inference.EmbeddingValue.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceEmbeddingInferenceResult
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.EmbeddingValue: HTTP.Interface {}

extension ElasticElasticsearchContracts4.Inference.EmbeddingValue.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_inference/embedding"
        \.inferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.EmbeddingValue.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.EmbeddingValue.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.EmbeddingValue {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts4.Inference.EmbeddingValue.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.EmbeddingValue.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var input: Elastic.Elasticsearch.InferenceEmbeddingInput
        public var inputType: String?
        public var taskSettings: JSON?

        public init(input: Elastic.Elasticsearch.InferenceEmbeddingInput, inputType: String? = nil, taskSettings: JSON? = nil) {
            self.input = input
            self.inputType = inputType
            self.taskSettings = taskSettings
        }
    }
}
