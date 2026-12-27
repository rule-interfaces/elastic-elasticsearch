public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml {
    public struct AnomalyDetectors: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ml {
    public var anomalyDetectors: Elastic.Elasticsearch.Path.Ml.AnomalyDetectors { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors {
    public func get(allowNoMatch: Bool? = nil, excludeGenerated: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Reply.GetQuery {
        try await self.contract.ml.anomalyDetectors.get(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Request.GetQuery(allowNoMatch: allowNoMatch, excludeGenerated: excludeGenerated))
    }
}
