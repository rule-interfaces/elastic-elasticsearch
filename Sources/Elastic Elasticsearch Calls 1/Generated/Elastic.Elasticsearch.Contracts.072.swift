public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Cluster {
    public struct Reroute: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cluster {
    public var reroute: Elastic.Elasticsearch.Path.Cluster.Reroute { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cluster.Reroute {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts1.Cluster.Reroute.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts1.Cluster.Reroute.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Cluster.Reroute.Reply.CallAsFunction {
        try await self.contract.cluster.reroute(query, request)
    }
}
