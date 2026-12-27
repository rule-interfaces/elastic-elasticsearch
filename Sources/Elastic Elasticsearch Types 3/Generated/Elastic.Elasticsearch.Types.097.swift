public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogstashPipeline: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var lastModified: Elastic.Elasticsearch.DateTime
        public var pipeline: String
        public var pipelineMetadata: Elastic.Elasticsearch.LogstashPipelineMetadata
        public var pipelineSettings: Elastic.Elasticsearch.LogstashPipelineSettings
        public var username: String

        public init(
            description: String,
            lastModified: Elastic.Elasticsearch.DateTime,
            pipeline: String,
            pipelineMetadata: Elastic.Elasticsearch.LogstashPipelineMetadata,
            pipelineSettings: Elastic.Elasticsearch.LogstashPipelineSettings,
            username: String
        ) {
            self.description = description
            self.lastModified = lastModified
            self.pipeline = pipeline
            self.pipelineMetadata = pipelineMetadata
            self.pipelineSettings = pipelineSettings
            self.username = username
        }
    }
}
