public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Item.Shrink {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
        package let target: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Shrink {
    public func callAsFunction(_ target: String) -> Elastic.Elasticsearch.Path.Item.Shrink.Item { .init(contract: contract, index: index, target: target) }
}

extension Elastic.Elasticsearch.Path.Item.Shrink.Item {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts3.Shrink.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts3.Shrink.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Shrink.Reply.CallAsFunction {
        try await self.contract.shrink(index: self.index, target: self.target, query, request)
    }

    public func put(
        _ query: ElasticElasticsearchContracts3.Shrink.RequestValues.PutQuery,
        _ request: ElasticElasticsearchContracts3.Shrink.RequestValues.Put
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Shrink.Reply.Put {
        try await self.contract.shrink.put(index: self.index, target: self.target, query, request)
    }
}
