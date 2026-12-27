public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceInferenceEndpointInfoELSER: Hashable, Sendable, JSON.Coded {
        public var service: String
        public var serviceSettings: JSON
        public var inferenceId: String
        public let taskType: Elastic.Elasticsearch.InferenceInferenceEndpointInfoELSER.TaskType
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        public var taskSettings: JSON?

        public init(service: String, serviceSettings: JSON, inferenceId: String, chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil, taskSettings: JSON? = nil) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.inferenceId = inferenceId
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
            self.taskType = .sparseEmbedding
        }

        private init(
            service: String,
            serviceSettings: JSON,
            inferenceId: String,
            taskType: Elastic.Elasticsearch.InferenceInferenceEndpointInfoELSER.TaskType,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?,
            taskSettings: JSON?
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

extension Elastic.Elasticsearch.InferenceInferenceEndpointInfoELSER.TaskType {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.InferenceInferenceEndpointInfoELSER {
    public enum TaskType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sparseEmbedding = "sparse_embedding"
    }
}
