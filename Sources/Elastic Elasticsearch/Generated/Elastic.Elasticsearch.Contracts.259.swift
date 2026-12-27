public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Item {
    public struct Count: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var count: Elastic.Elasticsearch.Path.Item.Count { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Count {
    public func get(
        _ query: ElasticElasticsearchContracts2.Count.RequestValues.GetIndexQuery,
        _ request: ElasticElasticsearchContracts2.Count.RequestValues.GetIndex
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Count.Reply.GetIndex {
        try await self.contract.count.get(index: self.index, query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionIndexQuery,
        _ request: ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionIndex
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Count.Reply.CallAsFunctionIndex {
        try await self.contract.count(index: self.index, query, request)
    }
}
