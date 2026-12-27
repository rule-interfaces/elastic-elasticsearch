public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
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
    public struct Update: Update.Interface, Sendable {
        public protocol Interface {
            func replace(
                inferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.Update.Request.ReplaceInferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.Update.Request.ReplaceInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfo
            func replace(
                taskType: String,
                inferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.Update.Request.ReplaceTaskTypeQuery,
                _ request: ElasticElasticsearchContracts4.Inference.Update.Request.ReplaceTaskType
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfo
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.Update: HTTP.Interface {}

extension ElasticElasticsearchContracts4.Inference.Update.ReplaceInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_inference"
        \.inferenceId
        "_update"
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.Update.Request.ReplaceInferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.Update.Request.ReplaceInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.Update.ReplaceTaskType: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_inference"
        \.taskType
        \.inferenceId
        "_update"
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.Update.Request.ReplaceTaskTypeQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.Update.Request.ReplaceTaskType.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.Update {
    public enum Request {}
}

extension ElasticElasticsearchContracts4.Inference.Update.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.Update.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceInferenceId: Hashable, Sendable, JSON.Coded {
        public var service: String
        public var serviceSettings: JSON
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        public var taskSettings: JSON?

        public init(service: String, serviceSettings: JSON, chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil, taskSettings: JSON? = nil) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.Update.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceTaskTypeQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.Update.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceTaskType: Hashable, Sendable, JSON.Coded {
        public var service: String
        public var serviceSettings: JSON
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        public var taskSettings: JSON?

        public init(service: String, serviceSettings: JSON, chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil, taskSettings: JSON? = nil) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
        }
    }
}
