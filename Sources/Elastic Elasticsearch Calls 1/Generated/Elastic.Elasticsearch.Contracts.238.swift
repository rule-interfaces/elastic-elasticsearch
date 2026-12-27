import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path.Logstash {
    public struct Pipeline: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Logstash {
    public var pipeline: Elastic.Elasticsearch.Path.Logstash.Pipeline { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Logstash.Pipeline {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.LogstashPipeline] { try await self.contract.logstash.pipeline.get() }
}
