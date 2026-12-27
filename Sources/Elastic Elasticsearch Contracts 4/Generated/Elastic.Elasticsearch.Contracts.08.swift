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
    public struct Rerank: Rerank.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                inferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.Rerank.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts4.Inference.Rerank.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceRerankedInferenceResult
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.Rerank: HTTP.Interface {}

extension ElasticElasticsearchContracts4.Inference.Rerank.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_inference/rerank"
        \.inferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.Rerank.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.Rerank.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.Rerank {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts4.Inference.Rerank.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.Rerank.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var query: Elastic.Elasticsearch.InferenceRerankRerankQuery
        public var input: Elastic.Elasticsearch.InferenceRerankRerankInput
        public var returnDocuments: Bool?
        public var topN: Int64?
        public var taskSettings: JSON?

        public init(
            query: Elastic.Elasticsearch.InferenceRerankRerankQuery,
            input: Elastic.Elasticsearch.InferenceRerankRerankInput,
            returnDocuments: Bool? = nil,
            topN: Int64? = nil,
            taskSettings: JSON? = nil
        ) {
            self.query = query
            self.input = input
            self.returnDocuments = returnDocuments
            self.topN = topN
            self.taskSettings = taskSettings
        }
    }
}
