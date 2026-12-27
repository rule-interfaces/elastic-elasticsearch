public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Item.Explain {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Explain {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Item.Explain.Item { .init(contract: contract, index: index, id: id) }
}

extension Elastic.Elasticsearch.Path.Item.Explain.Item {
    public func get(
        _ query: ElasticElasticsearchContracts2.Explain.RequestValues.GetQuery,
        _ request: ElasticElasticsearchContracts2.Explain.RequestValues.Get
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Explain.Reply.Get {
        try await self.contract.explain.get(index: self.index, id: self.id, query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts2.Explain.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts2.Explain.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Explain.Reply.CallAsFunction {
        try await self.contract.explain(index: self.index, id: self.id, query, request)
    }
}
