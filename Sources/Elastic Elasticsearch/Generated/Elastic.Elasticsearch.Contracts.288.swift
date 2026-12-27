public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Item.Clone {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
        package let target: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Clone {
    public func callAsFunction(_ target: String) -> Elastic.Elasticsearch.Path.Item.Clone.Item { .init(contract: contract, index: index, target: target) }
}

extension Elastic.Elasticsearch.Path.Item.Clone.Item {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts3.Clone.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts3.Clone.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Clone.Reply.CallAsFunction {
        try await self.contract.clone(index: self.index, target: self.target, query, request)
    }

    public func put(
        _ query: ElasticElasticsearchContracts3.Clone.RequestValues.PutQuery,
        _ request: ElasticElasticsearchContracts3.Clone.RequestValues.Put
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Clone.Reply.Put {
        try await self.contract.clone.put(index: self.index, target: self.target, query, request)
    }
}
