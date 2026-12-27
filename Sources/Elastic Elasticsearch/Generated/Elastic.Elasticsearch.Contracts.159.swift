public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Transform: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var transform: Elastic.Elasticsearch.Path.Transform { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Transform {
    public func get(
        allowNoMatch: Bool? = nil,
        from: Int64? = nil,
        size: Int64? = nil,
        excludeGenerated: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Transform.Reply.GetQuery {
        try await self.contract.transform.get(ElasticElasticsearchContracts8.Transform.Request.GetQuery(allowNoMatch: allowNoMatch, from: from, size: size, excludeGenerated: excludeGenerated))
    }
}
