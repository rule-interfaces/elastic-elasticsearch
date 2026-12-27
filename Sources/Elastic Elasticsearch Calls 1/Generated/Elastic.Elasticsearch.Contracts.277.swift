public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml {
    public struct DeleteExpiredData: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ml {
    public var deleteExpiredData: Elastic.Elasticsearch.Path.Ml.DeleteExpiredData { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ml.DeleteExpiredData {
    public func delete(
        _ query: ElasticElasticsearchContracts5.Ml.DeleteExpiredData.Request.DeleteQuery2,
        _ request: ElasticElasticsearchContracts5.Ml.DeleteExpiredData.Request.DeleteQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DeleteExpiredData.Reply.DeleteQuery {
        try await self.contract.ml.deleteExpiredData.delete(query, request)
    }
}
