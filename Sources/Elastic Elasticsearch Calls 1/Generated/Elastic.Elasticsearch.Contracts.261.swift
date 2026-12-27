public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Snapshot {
    public struct Upgrade: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let jobId: String
        package let snapshotId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Snapshot {
    public var upgrade: Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Snapshot.Upgrade { .init(contract: contract, jobId: jobId, snapshotId: snapshotId) }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Snapshot.Upgrade {
    public func callAsFunction(
        waitForCompletion: Bool? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Upgrade.Reply.CallAsFunction {
        try await self.contract.ml.anomalyDetectors.modelSnapshots.upgrade(
            jobId: self.jobId,
            snapshotId: self.snapshotId,
            ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Upgrade.RequestValues.CallAsFunctionQuery(waitForCompletion: waitForCompletion, timeout: timeout)
        )
    }
}
