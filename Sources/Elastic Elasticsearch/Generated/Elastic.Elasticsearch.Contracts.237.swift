public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path {
    public struct SnapshotStep: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let repository: String
        package let snapshot: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func snapshot(_ repository: String, _ snapshot: String) -> Elastic.Elasticsearch.Path.SnapshotStep { .init(contract: contract, repository: repository, snapshot: snapshot) }
}

extension Elastic.Elasticsearch.Path.SnapshotStep {
    public func mount(
        _ query: ElasticElasticsearchContracts6.Snapshot.Request.MountQuery,
        _ request: ElasticElasticsearchContracts6.Snapshot.Request.Mount
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Snapshot.Reply.Mount {
        try await self.contract.snapshot.mount(repository: self.repository, snapshot: self.snapshot, query, request)
    }

    public func get(
        after: String? = nil,
        fromSortValue: String? = nil,
        ignoreUnavailable: Bool? = nil,
        indexDetails: Bool? = nil,
        indexNames: Bool? = nil,
        includeRepository: Bool? = nil,
        masterTimeout: String? = nil,
        order: ElasticElasticsearchContracts6.Snapshot.Request.GetRepositorySnapshotQuery.Order? = nil,
        offset: Int64? = nil,
        size: Int64? = nil,
        slmPolicyFilter: String? = nil,
        sort: ElasticElasticsearchContracts6.Snapshot.Request.GetRepositorySnapshotQuery.Sort? = nil,
        state: ElasticElasticsearchContracts6.Snapshot.Request.GetRepositorySnapshotQuery.State? = nil,
        verbose: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Snapshot.Reply.GetRepositorySnapshot {
        try await self.contract.snapshot.get(
            repository: self.repository,
            snapshot: self.snapshot,
            ElasticElasticsearchContracts6.Snapshot.Request.GetRepositorySnapshotQuery(
                after: after,
                fromSortValue: fromSortValue,
                ignoreUnavailable: ignoreUnavailable,
                indexDetails: indexDetails,
                indexNames: indexNames,
                includeRepository: includeRepository,
                masterTimeout: masterTimeout,
                order: order,
                offset: offset,
                size: size,
                slmPolicyFilter: slmPolicyFilter,
                sort: sort,
                state: state,
                verbose: verbose
            )
        )
    }

    public func post(
        _ query: ElasticElasticsearchContracts6.Snapshot.Request.PostRepositorySnapshotQuery,
        _ request: ElasticElasticsearchContracts6.Snapshot.Request.PostRepositorySnapshot
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Snapshot.Reply.PostRepositorySnapshot {
        try await self.contract.snapshot.post(repository: self.repository, snapshot: self.snapshot, query, request)
    }

    public func replace(
        _ query: ElasticElasticsearchContracts6.Snapshot.Request.ReplaceRepositorySnapshotQuery,
        _ request: ElasticElasticsearchContracts6.Snapshot.Request.ReplaceRepositorySnapshot
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Snapshot.Reply.ReplaceRepositorySnapshot {
        try await self.contract.snapshot.replace(repository: self.repository, snapshot: self.snapshot, query, request)
    }

    public func delete(masterTimeout: String? = nil, waitForCompletion: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.snapshot.delete(
            repository: self.repository,
            snapshot: self.snapshot,
            ElasticElasticsearchContracts6.Snapshot.Request.DeleteRepositorySnapshotQuery(masterTimeout: masterTimeout, waitForCompletion: waitForCompletion)
        )
    }

    public func restore(
        _ query: ElasticElasticsearchContracts6.Snapshot.Request.RestoreQuery,
        _ request: ElasticElasticsearchContracts6.Snapshot.Request.Restore
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Snapshot.Reply.Restore {
        try await self.contract.snapshot.restore(repository: self.repository, snapshot: self.snapshot, query, request)
    }
}
