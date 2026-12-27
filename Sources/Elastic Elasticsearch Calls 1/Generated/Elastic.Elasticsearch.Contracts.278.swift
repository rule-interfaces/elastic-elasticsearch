public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.DeleteExpiredData {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let jobId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.DeleteExpiredData {
    public func callAsFunction(_ jobId: String) -> Elastic.Elasticsearch.Path.Ml.DeleteExpiredData.Item { .init(contract: contract, jobId: jobId) }
}

extension Elastic.Elasticsearch.Path.Ml.DeleteExpiredData.Item {
    public func delete(
        _ query: ElasticElasticsearchContracts5.Ml.DeleteExpiredData.Request.DeleteJobIdQuery,
        _ request: ElasticElasticsearchContracts5.Ml.DeleteExpiredData.Request.DeleteJobId
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DeleteExpiredData.Reply.DeleteJobId {
        try await self.contract.ml.deleteExpiredData.delete(jobId: self.jobId, query, request)
    }
}
