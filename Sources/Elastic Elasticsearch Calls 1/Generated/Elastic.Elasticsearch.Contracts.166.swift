public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.IndexTemplate {
    public struct Simulate: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.IndexTemplate {
    public var simulate: Elastic.Elasticsearch.Path.IndexTemplate.Simulate { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.IndexTemplate.Simulate {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts3.IndexTemplate.Simulate.RequestValues.CallAsFunctionQuery2,
        _ request: ElasticElasticsearchContracts3.IndexTemplate.Simulate.RequestValues.CallAsFunctionQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.IndexTemplate.Simulate.Reply.CallAsFunctionQuery {
        try await self.contract.indexTemplate.simulate(query, request)
    }
}
