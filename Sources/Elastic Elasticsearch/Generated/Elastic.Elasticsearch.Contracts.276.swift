public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Item.Graph {
    public struct Explore: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Graph {
    public var explore: Elastic.Elasticsearch.Path.Item.Graph.Explore { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Graph.Explore {
    public func get(
        _ query: ElasticElasticsearchContracts2.Graph.Explore.RequestValues.GetQuery,
        _ request: ElasticElasticsearchContracts2.Graph.Explore.RequestValues.Get
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Graph.Explore.Reply.Get {
        try await self.contract.graph.explore.get(index: self.index, query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts2.Graph.Explore.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts2.Graph.Explore.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Graph.Explore.Reply.CallAsFunction {
        try await self.contract.graph.explore(index: self.index, query, request)
    }
}
