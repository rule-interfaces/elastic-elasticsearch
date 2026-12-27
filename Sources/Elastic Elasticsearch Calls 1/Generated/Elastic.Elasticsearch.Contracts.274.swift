public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml {
    public struct Datafeeds: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ml {
    public var datafeeds: Elastic.Elasticsearch.Path.Ml.Datafeeds { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ml.Datafeeds {
    public func get(allowNoMatch: Bool? = nil, excludeGenerated: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Datafeeds.Reply.GetQuery {
        try await self.contract.ml.datafeeds.get(ElasticElasticsearchContracts5.Ml.Datafeeds.Request.GetQuery(allowNoMatch: allowNoMatch, excludeGenerated: excludeGenerated))
    }
}
