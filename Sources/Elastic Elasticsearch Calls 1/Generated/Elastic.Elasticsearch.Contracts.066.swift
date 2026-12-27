public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Cluster.Allocation {
    public struct Explain: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cluster.Allocation {
    public var explain: Elastic.Elasticsearch.Path.Cluster.Allocation.Explain { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cluster.Allocation.Explain {
    public func get(
        _ query: ElasticElasticsearchContracts1.Cluster.Allocation.Explain.RequestValues.GetQuery,
        _ request: ElasticElasticsearchContracts1.Cluster.Allocation.Explain.RequestValues.Get
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.Get {
        try await self.contract.cluster.allocation.explain.get(query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts1.Cluster.Allocation.Explain.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts1.Cluster.Allocation.Explain.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Cluster.Allocation.Explain.Reply.CallAsFunction {
        try await self.contract.cluster.allocation.explain(query, request)
    }
}
