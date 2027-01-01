public import Async_Sequence
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts4.Inference {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ChatCompletion: ChatCompletion.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                inferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.ChatCompletion.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts4.Inference.ChatCompletion.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceChatCompletionInferenceResult
            func stream(
                inferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.ChatCompletion.RequestValues.StreamQuery,
                _ request: ElasticElasticsearchContracts4.Inference.ChatCompletion.RequestValues.Stream
            ) async throws(Elastic.Elasticsearch.Failure) -> Async::Async.Sequence.Witness<JSON, Elastic.Elasticsearch.Failure>
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.ChatCompletion: HTTP.Interface {}

extension ElasticElasticsearchContracts4.Inference.ChatCompletion.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_inference/chat_completion"
        \.inferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.ChatCompletion.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.ChatCompletion.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.ChatCompletion.Stream: HTTP.Streaming {
    public typealias Part = JSON

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_inference/chat_completion"
        \.inferenceId
        "_stream"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.ChatCompletion.RequestValues.StreamQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.ChatCompletion.RequestValues.Stream.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events, end: .word("[DONE]")) }
}

extension ElasticElasticsearchContracts4.Inference.ChatCompletion {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts4.Inference.ChatCompletion.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.ChatCompletion.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var messages: [Elastic.Elasticsearch.InferenceMessage]
        public var model: String?
        public var maxCompletionTokens: Int64?
        public var reasoning: Elastic.Elasticsearch.InferenceReasoning?
        public var cacheControl: Elastic.Elasticsearch.InferenceCacheControl?
        public var sessionId: String?
        public var stop: [String]?
        public var temperature: Double?
        public var toolChoice: Elastic.Elasticsearch.InferenceCompletionToolType?
        public var tools: [Elastic.Elasticsearch.InferenceCompletionTool]?
        public var topP: Double?

        public init(
            messages: [Elastic.Elasticsearch.InferenceMessage],
            model: String? = nil,
            maxCompletionTokens: Int64? = nil,
            reasoning: Elastic.Elasticsearch.InferenceReasoning? = nil,
            cacheControl: Elastic.Elasticsearch.InferenceCacheControl? = nil,
            sessionId: String? = nil,
            stop: [String]? = nil,
            temperature: Double? = nil,
            toolChoice: Elastic.Elasticsearch.InferenceCompletionToolType? = nil,
            tools: [Elastic.Elasticsearch.InferenceCompletionTool]? = nil,
            topP: Double? = nil
        ) {
            self.messages = messages
            self.model = model
            self.maxCompletionTokens = maxCompletionTokens
            self.reasoning = reasoning
            self.cacheControl = cacheControl
            self.sessionId = sessionId
            self.stop = stop
            self.temperature = temperature
            self.toolChoice = toolChoice
            self.tools = tools
            self.topP = topP
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.ChatCompletion.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct StreamQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.ChatCompletion.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stream: Hashable, Sendable, JSON.Coded {
        public var messages: [Elastic.Elasticsearch.InferenceMessage]
        public var model: String?
        public var maxCompletionTokens: Int64?
        public var reasoning: Elastic.Elasticsearch.InferenceReasoning?
        public var cacheControl: Elastic.Elasticsearch.InferenceCacheControl?
        public var sessionId: String?
        public var stop: [String]?
        public var temperature: Double?
        public var toolChoice: Elastic.Elasticsearch.InferenceCompletionToolType?
        public var tools: [Elastic.Elasticsearch.InferenceCompletionTool]?
        public var topP: Double?

        public init(
            messages: [Elastic.Elasticsearch.InferenceMessage],
            model: String? = nil,
            maxCompletionTokens: Int64? = nil,
            reasoning: Elastic.Elasticsearch.InferenceReasoning? = nil,
            cacheControl: Elastic.Elasticsearch.InferenceCacheControl? = nil,
            sessionId: String? = nil,
            stop: [String]? = nil,
            temperature: Double? = nil,
            toolChoice: Elastic.Elasticsearch.InferenceCompletionToolType? = nil,
            tools: [Elastic.Elasticsearch.InferenceCompletionTool]? = nil,
            topP: Double? = nil
        ) {
            self.messages = messages
            self.model = model
            self.maxCompletionTokens = maxCompletionTokens
            self.reasoning = reasoning
            self.cacheControl = cacheControl
            self.sessionId = sessionId
            self.stop = stop
            self.temperature = temperature
            self.toolChoice = toolChoice
            self.tools = tools
            self.topP = topP
        }
    }
}
