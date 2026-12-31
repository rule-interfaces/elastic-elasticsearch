public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Item {
    public struct Bulk: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var bulk: Elastic.Elasticsearch.Path.Item.Bulk { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Bulk {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts1.Bulk.RequestValues.CallAsFunctionIndexQuery,
        _ request: [Elastic.Elasticsearch.BulkLine]
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Bulk.Reply.CallAsFunctionIndex {
        try await self.contract.bulk(index: self.index, query, request)
    }

    public func put(
        _ query: ElasticElasticsearchContracts1.Bulk.RequestValues.PutIndexQuery,
        _ request: [Elastic.Elasticsearch.BulkLine]
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Bulk.Reply.PutIndex {
        try await self.contract.bulk.put(index: self.index, query, request)
    }
}
