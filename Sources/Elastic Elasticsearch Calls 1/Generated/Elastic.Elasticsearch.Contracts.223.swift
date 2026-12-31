import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Ingest {
    public struct Pipeline: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ingest {
    public var pipeline: Elastic.Elasticsearch.Path.Ingest.Pipeline { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ingest.Pipeline {
    public func get(masterTimeout: String? = nil, summary: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IngestPipeline] {
        try await self.contract.ingest.pipeline.get(ElasticElasticsearchContracts4.Ingest.Pipeline.Request.GetQuery(masterTimeout: masterTimeout, summary: summary))
    }
}
