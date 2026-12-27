public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts4.Logstash {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pipeline: Pipeline.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.LogstashPipeline]
            func replace(id: String, _ request: ElasticElasticsearchContracts4.Logstash.Pipeline.Request.Replace) async throws(Elastic.Elasticsearch.Failure) -> JSON
            func delete(id: String) async throws(Elastic.Elasticsearch.Failure) -> JSON
            func get() async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.LogstashPipeline]
        }
    }
}

extension ElasticElasticsearchContracts4.Logstash.Pipeline: HTTP.Interface {}

extension ElasticElasticsearchContracts4.Logstash.Pipeline.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_logstash/pipeline"
        \.id
    }
}

extension ElasticElasticsearchContracts4.Logstash.Pipeline.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_logstash/pipeline"
        \.id
        HTTP.Body.json(ElasticElasticsearchContracts4.Logstash.Pipeline.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts4.Logstash.Pipeline.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_logstash/pipeline"
        \.id
    }
}

extension ElasticElasticsearchContracts4.Logstash.Pipeline.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_logstash/pipeline"
    }
}

extension ElasticElasticsearchContracts4.Logstash.Pipeline {
    public enum Request {}
}

extension ElasticElasticsearchContracts4.Logstash.Pipeline.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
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
