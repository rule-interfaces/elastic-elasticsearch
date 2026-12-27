public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3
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
    public struct TextEmbedding: TextEmbedding.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                inferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.TextEmbedding.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts4.Inference.TextEmbedding.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceTextEmbeddingInferenceResult
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.TextEmbedding: HTTP.Interface {}

extension ElasticElasticsearchContracts4.Inference.TextEmbedding.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_inference/text_embedding"
        \.inferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.TextEmbedding.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.TextEmbedding.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.TextEmbedding {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts4.Inference.TextEmbedding.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.TextEmbedding.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var input: ElasticElasticsearchContracts4.Inference.TextEmbedding.RequestValues.CallAsFunction.Input
        public var inputType: String?
        public var taskSettings: JSON?

        public init(input: ElasticElasticsearchContracts4.Inference.TextEmbedding.RequestValues.CallAsFunction.Input, inputType: String? = nil, taskSettings: JSON? = nil) {
            self.input = input
            self.inputType = inputType
            self.taskSettings = taskSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.TextEmbedding.RequestValues.CallAsFunction.Input {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts4.Inference.TextEmbedding.RequestValues.CallAsFunction {
    public enum Input: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
