import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogstashPipelineSettings: Hashable, Sendable, JSON.Coded {
        @Named("pipeline.workers")
        public var pipelineWorkers: Int64
        @Named("pipeline.batch.size")
        public var pipelineBatchSize: Int64
        @Named("pipeline.batch.delay")
        public var pipelineBatchDelay: Int64
        @Named("queue.type")
        public var queueType: String
        @Named("queue.max_bytes")
        public var queueMaxBytes: String
        @Named("queue.checkpoint.writes")
        public var queueCheckpointWrites: Int64

        public init(pipelineWorkers: Int64, pipelineBatchSize: Int64, pipelineBatchDelay: Int64, queueType: String, queueMaxBytes: String, queueCheckpointWrites: Int64) {
            self.pipelineWorkers = pipelineWorkers
            self.pipelineBatchSize = pipelineBatchSize
            self.pipelineBatchDelay = pipelineBatchDelay
            self.queueType = queueType
            self.queueMaxBytes = queueMaxBytes
            self.queueCheckpointWrites = queueCheckpointWrites
        }
    }
}
