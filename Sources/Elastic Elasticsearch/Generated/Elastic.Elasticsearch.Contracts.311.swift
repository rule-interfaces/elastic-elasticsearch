public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Item.Split {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
        package let target: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Split {
    public func callAsFunction(_ target: String) -> Elastic.Elasticsearch.Path.Item.Split.Item { .init(contract: contract, index: index, target: target) }
}

extension Elastic.Elasticsearch.Path.Item.Split.Item {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts3.Split.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts3.Split.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Split.Reply.CallAsFunction {
        try await self.contract.split(index: self.index, target: self.target, query, request)
    }

    public func put(
        _ query: ElasticElasticsearchContracts3.Split.RequestValues.PutQuery,
        _ request: ElasticElasticsearchContracts3.Split.RequestValues.Put
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Split.Reply.Put {
        try await self.contract.split.put(index: self.index, target: self.target, query, request)
    }
}
