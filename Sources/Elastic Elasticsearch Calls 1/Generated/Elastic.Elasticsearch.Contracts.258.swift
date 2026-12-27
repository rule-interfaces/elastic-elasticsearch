public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let jobId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item {
    public var stats: Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Stats { .init(contract: contract, jobId: jobId) }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Stats {
    public func get(allowNoMatch: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Stats.Reply.GetJobId {
        try await self.contract.ml.anomalyDetectors.stats.get(jobId: self.jobId, ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Stats.Request.GetJobIdQuery(allowNoMatch: allowNoMatch))
    }
}
