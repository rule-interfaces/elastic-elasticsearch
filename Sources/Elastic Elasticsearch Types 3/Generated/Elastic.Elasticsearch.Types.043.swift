public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceInferenceEndpointInfoAlibabaCloudAI: Hashable, Sendable, JSON.Coded {
        public var service: String
        public var serviceSettings: JSON
        public var inferenceId: String
        public var taskType: Elastic.Elasticsearch.InferenceInferenceEndpointInfoAlibabaCloudAI.TaskType
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        public var taskSettings: JSON?

        public init(
            service: String,
            serviceSettings: JSON,
            inferenceId: String,
            taskType: Elastic.Elasticsearch.InferenceInferenceEndpointInfoAlibabaCloudAI.TaskType,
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

extension Elastic.Elasticsearch.InferenceInferenceEndpointInfoAlibabaCloudAI.TaskType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text_embedding": .textEmbedding
            case "rerank": .rerank
            case "completion": .completion
            case "sparse_embedding": .sparseEmbedding
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .textEmbedding: "text_embedding"
        case .rerank: "rerank"
        case .completion: "completion"
        case .sparseEmbedding: "sparse_embedding"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.InferenceInferenceEndpointInfoAlibabaCloudAI {
    public enum TaskType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case textEmbedding
        case rerank
        case completion
        case sparseEmbedding
        case other(String)
    }
}
