public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.SnapshotStep {
    public struct TargetSnapshot: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let repository: String
        package let snapshot: String
        package let targetSnapshot: String
    }
}

extension Elastic.Elasticsearch.Path.SnapshotStep {
    public func targetSnapshot(_ targetSnapshot: String) -> Elastic.Elasticsearch.Path.SnapshotStep.TargetSnapshot {
        .init(contract: contract, repository: repository, snapshot: snapshot, targetSnapshot: targetSnapshot)
    }
}

extension Elastic.Elasticsearch.Path.SnapshotStep.TargetSnapshot {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts6.Snapshot.Clone.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts6.Snapshot.Clone.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.snapshot.clone(repository: self.repository, snapshot: self.snapshot, targetSnapshot: self.targetSnapshot, query, request)
    }
}
