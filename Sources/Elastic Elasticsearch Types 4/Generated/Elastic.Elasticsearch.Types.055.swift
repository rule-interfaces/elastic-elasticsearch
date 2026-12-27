public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceInferenceEndpointInfo: Hashable, Sendable, JSON.Coded {
        public var service: String
        public var serviceSettings: JSON
        public var inferenceId: String
        public var taskType: Elastic.Elasticsearch.InferenceInferenceEndpointInfo.TaskType
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        public var taskSettings: JSON?
        public var metadata: Elastic.Elasticsearch.InferenceEndpointMetadata?

        public init(
            service: String,
            serviceSettings: JSON,
            inferenceId: String,
            taskType: Elastic.Elasticsearch.InferenceInferenceEndpointInfo.TaskType,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
            taskSettings: JSON? = nil,
            metadata: Elastic.Elasticsearch.InferenceEndpointMetadata? = nil
        ) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.inferenceId = inferenceId
            self.taskType = taskType
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
            self.metadata = metadata
        }
    }
}

extension Elastic.Elasticsearch.InferenceInferenceEndpointInfo.TaskType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sparse_embedding": .sparseEmbedding
            case "text_embedding": .textEmbedding
            case "rerank": .rerank
            case "completion": .completion
            case "chat_completion": .chatCompletion
            case "embedding": .embedding
            case "document_extraction": .documentExtraction
            case "decision": .decision
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sparseEmbedding: "sparse_embedding"
        case .textEmbedding: "text_embedding"
        case .rerank: "rerank"
        case .completion: "completion"
        case .chatCompletion: "chat_completion"
        case .embedding: "embedding"
        case .documentExtraction: "document_extraction"
        case .decision: "decision"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.InferenceInferenceEndpointInfo {
    public enum TaskType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sparseEmbedding
        case textEmbedding
        case rerank
        case completion
        case chatCompletion
        case embedding
        case documentExtraction
        case decision
        case other(String)
    }
}
