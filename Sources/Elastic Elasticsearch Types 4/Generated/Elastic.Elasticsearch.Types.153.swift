public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesIngestStats: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var current: Int64
        public var failed: Int64
        public var processors: [[String: Elastic.Elasticsearch.NodesKeyedProcessor]]
        public var timeInMillis: Int64
        public var ingestedAsFirstPipelineInBytes: Int64
        public var producedAsFirstPipelineInBytes: Int64
        public var time: Elastic.Elasticsearch.Duration?
        public var ingestedAsFirstPipeline: Elastic.Elasticsearch.ByteSize?
        public var producedAsFirstPipeline: Elastic.Elasticsearch.ByteSize?

        public init(
            count: Int64,
            current: Int64,
            failed: Int64,
            processors: [[String: Elastic.Elasticsearch.NodesKeyedProcessor]],
            timeInMillis: Int64,
            ingestedAsFirstPipelineInBytes: Int64,
            producedAsFirstPipelineInBytes: Int64,
            time: Elastic.Elasticsearch.Duration? = nil,
            ingestedAsFirstPipeline: Elastic.Elasticsearch.ByteSize? = nil,
            producedAsFirstPipeline: Elastic.Elasticsearch.ByteSize? = nil
        ) {
            self.count = count
            self.current = current
            self.failed = failed
            self.processors = processors
            self.timeInMillis = timeInMillis
            self.ingestedAsFirstPipelineInBytes = ingestedAsFirstPipelineInBytes
            self.producedAsFirstPipelineInBytes = producedAsFirstPipelineInBytes
            self.time = time
            self.ingestedAsFirstPipeline = ingestedAsFirstPipeline
            self.producedAsFirstPipeline = producedAsFirstPipeline
        }
    }
}
