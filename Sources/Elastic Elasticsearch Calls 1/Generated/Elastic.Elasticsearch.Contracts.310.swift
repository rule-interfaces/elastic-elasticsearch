public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Mtermvectors: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var mtermvectors: Elastic.Elasticsearch.Path.Mtermvectors { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Mtermvectors {
    public func get(
        _ query: ElasticElasticsearchContracts5.Mtermvectors.RequestValues.GetQuery2,
        _ request: ElasticElasticsearchContracts5.Mtermvectors.RequestValues.GetQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Mtermvectors.Reply.GetQuery {
        try await self.contract.mtermvectors.get(query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts5.Mtermvectors.RequestValues.CallAsFunctionQuery2,
        _ request: ElasticElasticsearchContracts5.Mtermvectors.RequestValues.CallAsFunctionQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Mtermvectors.Reply.CallAsFunctionQuery {
        try await self.contract.mtermvectors(query, request)
    }
}
