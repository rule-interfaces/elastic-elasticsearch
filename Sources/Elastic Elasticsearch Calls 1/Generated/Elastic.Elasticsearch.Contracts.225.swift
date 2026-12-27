public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Ingest.Pipeline {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Ingest.Pipeline {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Ingest.Pipeline.Item { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Ingest.Pipeline.Item {
    public func get(masterTimeout: String? = nil, summary: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IngestPipeline] {
        try await self.contract.ingest.pipeline.get(id: self.id, ElasticElasticsearchContracts4.Ingest.Pipeline.Request.GetIdQuery(masterTimeout: masterTimeout, summary: summary))
    }

    public func replace(
        _ query: ElasticElasticsearchContracts4.Ingest.Pipeline.Request.ReplaceQuery,
        _ request: ElasticElasticsearchContracts4.Ingest.Pipeline.Request.Replace
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ingest.pipeline.replace(id: self.id, query, request)
    }

    public func delete(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ingest.pipeline.delete(id: self.id, ElasticElasticsearchContracts4.Ingest.Pipeline.Request.DeleteQuery(masterTimeout: masterTimeout, timeout: timeout))
    }
}
