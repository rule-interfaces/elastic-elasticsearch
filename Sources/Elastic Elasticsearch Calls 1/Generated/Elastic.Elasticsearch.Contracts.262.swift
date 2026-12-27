public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Snapshot.Upgrade {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let jobId: String
        package let snapshotId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Snapshot.Upgrade {
    public var stats: Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Snapshot.Upgrade.Stats { .init(contract: contract, jobId: jobId, snapshotId: snapshotId) }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Snapshot.Upgrade.Stats {
    public func get(allowNoMatch: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Upgrade.Stats.Reply.Get {
        try await self.contract.ml.anomalyDetectors.modelSnapshots.upgrade.stats.get(
            jobId: self.jobId,
            snapshotId: self.snapshotId,
            ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Upgrade.Stats.Request.GetQuery(allowNoMatch: allowNoMatch)
        )
    }
}
