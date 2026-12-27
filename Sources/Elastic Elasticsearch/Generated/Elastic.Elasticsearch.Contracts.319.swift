public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Item {
    public struct Mtermvectors: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var mtermvectors: Elastic.Elasticsearch.Path.Item.Mtermvectors { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Mtermvectors {
    public func get(
        _ query: ElasticElasticsearchContracts5.Mtermvectors.RequestValues.GetIndexQuery,
        _ request: ElasticElasticsearchContracts5.Mtermvectors.RequestValues.GetIndex
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Mtermvectors.Reply.GetIndex {
        try await self.contract.mtermvectors.get(index: self.index, query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts5.Mtermvectors.RequestValues.CallAsFunctionIndexQuery,
        _ request: ElasticElasticsearchContracts5.Mtermvectors.RequestValues.CallAsFunctionIndex
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Mtermvectors.Reply.CallAsFunctionIndex {
        try await self.contract.mtermvectors(index: self.index, query, request)
    }
}
