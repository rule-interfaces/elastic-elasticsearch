public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Item.Termvectors {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Termvectors {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Item.Termvectors.Item { .init(contract: contract, index: index, id: id) }
}

extension Elastic.Elasticsearch.Path.Item.Termvectors.Item {
    public func get(
        _ query: ElasticElasticsearchContracts8.Termvectors.RequestValues.GetIndexIdQuery,
        _ request: ElasticElasticsearchContracts8.Termvectors.RequestValues.GetIndexId
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Termvectors.Reply.GetIndexId {
        try await self.contract.termvectors.get(index: self.index, id: self.id, query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts8.Termvectors.RequestValues.CallAsFunctionIndexIdQuery,
        _ request: ElasticElasticsearchContracts8.Termvectors.RequestValues.CallAsFunctionIndexId
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Termvectors.Reply.CallAsFunctionIndexId {
        try await self.contract.termvectors(index: self.index, id: self.id, query, request)
    }
}
