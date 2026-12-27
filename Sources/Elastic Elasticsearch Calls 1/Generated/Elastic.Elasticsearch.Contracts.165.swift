public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.IndexTemplate.SimulateIndex {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.IndexTemplate.SimulateIndex {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.IndexTemplate.SimulateIndex.Item { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.IndexTemplate.SimulateIndex.Item {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts3.IndexTemplate.SimulateIndex.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts3.IndexTemplate.SimulateIndex.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.IndexTemplate.SimulateIndex.Reply.CallAsFunction {
        try await self.contract.indexTemplate.simulateIndex(name: self.name, query, request)
    }
}
