public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_5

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
        routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
        timeout: String? = nil,
        connections: Elastic.Elasticsearch.GraphHop? = nil,
        controls: Elastic.Elasticsearch.GraphExploreControls? = nil,
        query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
        vertices: [Elastic.Elasticsearch.GraphVertexDefinition]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Graph.Explore.Reply.Get {
        try await self.contract.graph.explore.get(
            index: self.index,
            ElasticElasticsearchContracts2.Graph.Explore.RequestValues.GetQuery(routing: routing, timeout: timeout),
            ElasticElasticsearchContracts2.Graph.Explore.RequestValues.Get(connections: connections, controls: controls, query: query, vertices: vertices)
        )
    }

    public func callAsFunction(
        routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
        timeout: String? = nil,
        connections: Elastic.Elasticsearch.GraphHop? = nil,
        controls: Elastic.Elasticsearch.GraphExploreControls? = nil,
        query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
        vertices: [Elastic.Elasticsearch.GraphVertexDefinition]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Graph.Explore.Reply.CallAsFunction {
        try await self.contract.graph.explore(
            index: self.index,
            ElasticElasticsearchContracts2.Graph.Explore.RequestValues.CallAsFunctionQuery(routing: routing, timeout: timeout),
            ElasticElasticsearchContracts2.Graph.Explore.RequestValues.CallAsFunction(connections: connections, controls: controls, query: query, vertices: vertices)
        )
    }
}
