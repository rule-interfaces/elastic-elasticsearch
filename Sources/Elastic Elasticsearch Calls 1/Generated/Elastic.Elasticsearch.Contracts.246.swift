public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors {
    public var stats: Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Stats { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Stats {
    public func get(allowNoMatch: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Stats.Reply.GetQuery {
        try await self.contract.ml.anomalyDetectors.stats.get(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Stats.Request.GetQuery(allowNoMatch: allowNoMatch))
    }
}
