public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path {
    public struct Bulk: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var bulk: Elastic.Elasticsearch.Path.Bulk { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Bulk {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts1.Bulk.RequestValues.CallAsFunctionQuery,
        _ request: [Elastic.Elasticsearch.BulkLine]
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Bulk.Reply.CallAsFunctionQuery {
        try await self.contract.bulk(query, request)
    }

    public func put(
        _ query: ElasticElasticsearchContracts1.Bulk.RequestValues.PutQuery,
        _ request: [Elastic.Elasticsearch.BulkLine]
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Bulk.Reply.PutQuery {
        try await self.contract.bulk.put(query, request)
    }
}
