public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item {
    public struct Snapshot: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let jobId: String
        package let snapshotId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item {
    public func snapshot(_ snapshotId: String) -> Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Snapshot { .init(contract: contract, jobId: jobId, snapshotId: snapshotId) }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Snapshot {
    public func get(
        _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.GetJobIdSnapshotIdQuery,
        _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.GetJobIdSnapshotId
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Reply.GetJobIdSnapshotId {
        try await self.contract.ml.anomalyDetectors.modelSnapshots.get(jobId: self.jobId, snapshotId: self.snapshotId, query, request)
    }

    public func update(
        _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.UpdateJobIdSnapshotIdQuery2,
        _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.UpdateJobIdSnapshotIdQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Reply.UpdateJobIdSnapshotIdQuery {
        try await self.contract.ml.anomalyDetectors.modelSnapshots.update(jobId: self.jobId, snapshotId: self.snapshotId, query, request)
    }

    public func delete() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ml.anomalyDetectors.modelSnapshots.delete(jobId: self.jobId, snapshotId: self.snapshotId)
    }

    public func revert(
        _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.RevertQuery,
        _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.Revert
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Reply.Revert {
        try await self.contract.ml.anomalyDetectors.modelSnapshots.revert(jobId: self.jobId, snapshotId: self.snapshotId, query, request)
    }

    public func update(
        description: String? = nil,
        retain: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Reply.UpdateJobIdSnapshotIdRequest {
        try await self.contract.ml.anomalyDetectors.modelSnapshots.update(
            jobId: self.jobId,
            snapshotId: self.snapshotId,
            ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.UpdateJobIdSnapshotIdRequest(description: description, retain: retain)
        )
    }
}
