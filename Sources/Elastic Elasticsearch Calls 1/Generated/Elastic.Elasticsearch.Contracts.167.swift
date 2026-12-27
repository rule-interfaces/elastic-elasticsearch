public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.IndexTemplate.Simulate {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.IndexTemplate.Simulate {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.IndexTemplate.Simulate.Item { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.IndexTemplate.Simulate.Item {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts3.IndexTemplate.Simulate.RequestValues.CallAsFunctionNameQuery,
        _ request: ElasticElasticsearchContracts3.IndexTemplate.Simulate.RequestValues.CallAsFunctionName
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.IndexTemplate.Simulate.Reply.CallAsFunctionName {
        try await self.contract.indexTemplate.simulate(name: self.name, query, request)
    }
}
