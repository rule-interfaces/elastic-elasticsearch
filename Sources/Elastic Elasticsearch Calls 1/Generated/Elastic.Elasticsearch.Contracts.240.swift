public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Mget: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var mget: Elastic.Elasticsearch.Path.Mget { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Mget {
    public func get(
        _ query: ElasticElasticsearchContracts4.Mget.RequestValues.GetQuery2,
        _ request: ElasticElasticsearchContracts4.Mget.RequestValues.GetQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Mget.Reply.GetQuery {
        try await self.contract.mget.get(query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts4.Mget.RequestValues.CallAsFunctionQuery2,
        _ request: ElasticElasticsearchContracts4.Mget.RequestValues.CallAsFunctionQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Mget.Reply.CallAsFunctionQuery {
        try await self.contract.mget(query, request)
    }
}
