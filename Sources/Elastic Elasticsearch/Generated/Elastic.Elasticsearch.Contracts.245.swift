public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.TransformStep {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let transformId: String
    }
}

extension Elastic.Elasticsearch.Path.TransformStep {
    public var stats: Elastic.Elasticsearch.Path.TransformStep.Stats { .init(contract: contract, transformId: transformId) }
}

extension Elastic.Elasticsearch.Path.TransformStep.Stats {
    public func get(
        allowNoMatch: Bool? = nil,
        basic: Bool? = nil,
        from: Int64? = nil,
        size: Int64? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Transform.Stats.Reply.Get {
        try await self.contract.transform.stats.get(
            transformId: self.transformId,
            ElasticElasticsearchContracts8.Transform.Stats.Request.GetQuery(allowNoMatch: allowNoMatch, basic: basic, from: from, size: size, timeout: timeout)
        )
    }
}
