public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceInferenceEndpointInfoHuggingFace: Hashable, Sendable, JSON.Coded {
        public var service: String
        public var serviceSettings: JSON
        public var inferenceId: String
        public var taskType: Elastic.Elasticsearch.InferenceInferenceEndpointInfoHuggingFace.TaskType
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        public var taskSettings: JSON?

        public init(
            service: String,
            serviceSettings: JSON,
            inferenceId: String,
            taskType: Elastic.Elasticsearch.InferenceInferenceEndpointInfoHuggingFace.TaskType,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
            taskSettings: JSON? = nil
        ) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.inferenceId = inferenceId
            self.taskType = taskType
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
        }
    }
}

extension Elastic.Elasticsearch.InferenceInferenceEndpointInfoHuggingFace.TaskType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "chat_completion": .chatCompletion
            case "completion": .completion
            case "rerank": .rerank
            case "text_embedding": .textEmbedding
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chatCompletion: "chat_completion"
        case .completion: "completion"
        case .rerank: "rerank"
        case .textEmbedding: "text_embedding"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.InferenceInferenceEndpointInfoHuggingFace {
    public enum TaskType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chatCompletion
        case completion
        case rerank
        case textEmbedding
        case other(String)
    }
}
