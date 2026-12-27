public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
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
    public struct DocumentExtraction: DocumentExtraction.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                inferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.DocumentExtraction.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts4.Inference.DocumentExtraction.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceDocumentExtractionInferenceResult
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.DocumentExtraction: HTTP.Interface {}

extension ElasticElasticsearchContracts4.Inference.DocumentExtraction.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_inference/document_extraction"
        \.inferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.DocumentExtraction.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.DocumentExtraction.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.DocumentExtraction {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts4.Inference.DocumentExtraction.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.DocumentExtraction.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var input: Elastic.Elasticsearch.InferenceDocumentExtractionDocumentExtractionInput
        public var taskSettings: Elastic.Elasticsearch.InferenceDocumentExtractionDocumentExtractionTaskSettings?

        public init(
            input: Elastic.Elasticsearch.InferenceDocumentExtractionDocumentExtractionInput,
            taskSettings: Elastic.Elasticsearch.InferenceDocumentExtractionDocumentExtractionTaskSettings? = nil
        ) {
            self.input = input
            self.taskSettings = taskSettings
        }
    }
}
