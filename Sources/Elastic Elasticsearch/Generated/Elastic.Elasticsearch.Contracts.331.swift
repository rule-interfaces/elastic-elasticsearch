public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Item {
    public struct Termvectors: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var termvectors: Elastic.Elasticsearch.Path.Item.Termvectors { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Termvectors {
    public func get(
        _ query: ElasticElasticsearchContracts8.Termvectors.RequestValues.GetIndexQuery2,
        _ request: ElasticElasticsearchContracts8.Termvectors.RequestValues.GetIndexQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Termvectors.Reply.GetIndexQuery {
        try await self.contract.termvectors.get(index: self.index, query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts8.Termvectors.RequestValues.CallAsFunctionIndexQuery2,
        _ request: ElasticElasticsearchContracts8.Termvectors.RequestValues.CallAsFunctionIndexQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Termvectors.Reply.CallAsFunctionIndexQuery {
        try await self.contract.termvectors(index: self.index, query, request)
    }
}
