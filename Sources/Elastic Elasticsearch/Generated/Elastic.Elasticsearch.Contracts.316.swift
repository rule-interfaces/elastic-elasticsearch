public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Item {
    public struct Mget: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var mget: Elastic.Elasticsearch.Path.Item.Mget { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Mget {
    public func get(
        _ query: ElasticElasticsearchContracts4.Mget.RequestValues.GetIndexQuery,
        _ request: ElasticElasticsearchContracts4.Mget.RequestValues.GetIndex
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Mget.Reply.GetIndex {
        try await self.contract.mget.get(index: self.index, query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts4.Mget.RequestValues.CallAsFunctionIndexQuery,
        _ request: ElasticElasticsearchContracts4.Mget.RequestValues.CallAsFunctionIndex
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Mget.Reply.CallAsFunctionIndex {
        try await self.contract.mget(index: self.index, query, request)
    }
}
