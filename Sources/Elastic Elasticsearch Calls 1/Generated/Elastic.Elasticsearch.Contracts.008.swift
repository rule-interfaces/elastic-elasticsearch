public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Reindex: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var reindex: Elastic.Elasticsearch.Path.Reindex { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Reindex {
    public func get(detailed: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Reindex.Reply.GetQuery {
        try await self.contract.reindex.get(ElasticElasticsearchContracts1.Reindex.RequestValues.GetQuery(detailed: detailed))
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts1.Reindex.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts1.Reindex.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Reindex.Reply.CallAsFunction {
        try await self.contract.reindex(query, request)
    }
}
