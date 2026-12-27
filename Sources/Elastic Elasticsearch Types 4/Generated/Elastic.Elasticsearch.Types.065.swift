public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlTrainedModelStats: Hashable, Sendable, JSON.Coded {
        public var modelId: String
        public var modelSizeStats: Elastic.Elasticsearch.MlTrainedModelSizeStats
        public var pipelineCount: Int64
        public var deploymentStats: Elastic.Elasticsearch.MlTrainedModelDeploymentStats?
        public var inferenceStats: Elastic.Elasticsearch.MlTrainedModelInferenceStats?
        public var ingest: [String: JSON]?

        public init(
            modelId: String,
            modelSizeStats: Elastic.Elasticsearch.MlTrainedModelSizeStats,
            pipelineCount: Int64,
            deploymentStats: Elastic.Elasticsearch.MlTrainedModelDeploymentStats? = nil,
            inferenceStats: Elastic.Elasticsearch.MlTrainedModelInferenceStats? = nil,
            ingest: [String: JSON]? = nil
        ) {
            self.modelId = modelId
            self.modelSizeStats = modelSizeStats
            self.pipelineCount = pipelineCount
            self.deploymentStats = deploymentStats
            self.inferenceStats = inferenceStats
            self.ingest = ingest
        }
    }
}
