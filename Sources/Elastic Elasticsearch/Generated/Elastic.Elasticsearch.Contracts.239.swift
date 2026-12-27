public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.SnapshotStep {
    public struct Status: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let repository: String
        package let snapshot: String
    }
}

extension Elastic.Elasticsearch.Path.SnapshotStep {
    public var status: Elastic.Elasticsearch.Path.SnapshotStep.Status { .init(contract: contract, repository: repository, snapshot: snapshot) }
}

extension Elastic.Elasticsearch.Path.SnapshotStep.Status {
    public func get(
        ignoreUnavailable: Bool? = nil,
        masterTimeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Snapshot.Status.Reply.GetRepositorySnapshot {
        try await self.contract.snapshot.status.get(
            repository: self.repository,
            snapshot: self.snapshot,
            ElasticElasticsearchContracts6.Snapshot.Status.Request.GetRepositorySnapshotQuery(ignoreUnavailable: ignoreUnavailable, masterTimeout: masterTimeout)
        )
    }
}
