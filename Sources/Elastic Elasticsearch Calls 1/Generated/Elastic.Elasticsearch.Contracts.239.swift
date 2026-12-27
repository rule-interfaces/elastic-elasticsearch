import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON

extension Elastic.Elasticsearch.Path.Logstash.Pipeline {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Logstash.Pipeline {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Logstash.Pipeline.Item { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Logstash.Pipeline.Item {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.LogstashPipeline] { try await self.contract.logstash.pipeline.get(id: self.id) }

    public func replace(
        description: String,
        lastModified: Elastic.Elasticsearch.DateTime,
        pipeline: String,
        pipelineMetadata: Elastic.Elasticsearch.LogstashPipelineMetadata,
        pipelineSettings: Elastic.Elasticsearch.LogstashPipelineSettings,
        username: String
    ) async throws(Elastic.Elasticsearch.Failure) -> JSON {
        try await self.contract.logstash.pipeline.replace(
            id: self.id,
            ElasticElasticsearchContracts4.Logstash.Pipeline.Request.Replace(
                description: description,
                lastModified: lastModified,
                pipeline: pipeline,
                pipelineMetadata: pipelineMetadata,
                pipelineSettings: pipelineSettings,
                username: username
            )
        )
    }

    public func delete() async throws(Elastic.Elasticsearch.Failure) -> JSON { try await self.contract.logstash.pipeline.delete(id: self.id) }
}
