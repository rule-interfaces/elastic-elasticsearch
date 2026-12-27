public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Count: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var count: Elastic.Elasticsearch.Path.Count { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Count {
    public func get(
        _ query: ElasticElasticsearchContracts2.Count.RequestValues.GetQuery2,
        _ request: ElasticElasticsearchContracts2.Count.RequestValues.GetQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Count.Reply.GetQuery {
        try await self.contract.count.get(query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionQuery2,
        _ request: ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Count.Reply.CallAsFunctionQuery {
        try await self.contract.count(query, request)
    }
}
