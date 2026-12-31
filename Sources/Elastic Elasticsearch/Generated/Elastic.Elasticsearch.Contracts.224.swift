public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6
public import JSON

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
        index: String,
        masterTimeout: String? = nil,
        waitForCompletion: Bool? = nil,
        storage: ElasticElasticsearchContracts6.Snapshot.Request.MountQuery.Storage? = nil,
        renamedIndex: String? = nil,
        indexSettings: [String: JSON]? = nil,
        ignoreIndexSettings: [String]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Snapshot.Reply.Mount {
        try await self.contract.snapshot.mount(
            repository: self.repository,
            snapshot: self.snapshot,
            ElasticElasticsearchContracts6.Snapshot.Request.MountQuery(masterTimeout: masterTimeout, waitForCompletion: waitForCompletion, storage: storage),
            ElasticElasticsearchContracts6.Snapshot.Request.Mount(index: index, renamedIndex: renamedIndex, indexSettings: indexSettings, ignoreIndexSettings: ignoreIndexSettings)
        )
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
        masterTimeout: String? = nil,
        waitForCompletion: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcards? = nil,
        featureStates: [String]? = nil,
        ignoreUnavailable: Bool? = nil,
        includeGlobalState: Bool? = nil,
        indices: Elastic.Elasticsearch.Indices? = nil,
        metadata: [String: JSON]? = nil,
        partial: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Snapshot.Reply.PostRepositorySnapshot {
        try await self.contract.snapshot.post(
            repository: self.repository,
            snapshot: self.snapshot,
            ElasticElasticsearchContracts6.Snapshot.Request.PostRepositorySnapshotQuery(masterTimeout: masterTimeout, waitForCompletion: waitForCompletion),
            ElasticElasticsearchContracts6.Snapshot.Request.PostRepositorySnapshot(
                expandWildcards: expandWildcards,
                featureStates: featureStates,
                ignoreUnavailable: ignoreUnavailable,
                includeGlobalState: includeGlobalState,
                indices: indices,
                metadata: metadata,
                partial: partial
            )
        )
    }

    public func replace(
        masterTimeout: String? = nil,
        waitForCompletion: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcards? = nil,
        featureStates: [String]? = nil,
        ignoreUnavailable: Bool? = nil,
        includeGlobalState: Bool? = nil,
        indices: Elastic.Elasticsearch.Indices? = nil,
        metadata: [String: JSON]? = nil,
        partial: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Snapshot.Reply.ReplaceRepositorySnapshot {
        try await self.contract.snapshot.replace(
            repository: self.repository,
            snapshot: self.snapshot,
            ElasticElasticsearchContracts6.Snapshot.Request.ReplaceRepositorySnapshotQuery(masterTimeout: masterTimeout, waitForCompletion: waitForCompletion),
            ElasticElasticsearchContracts6.Snapshot.Request.ReplaceRepositorySnapshot(
                expandWildcards: expandWildcards,
                featureStates: featureStates,
                ignoreUnavailable: ignoreUnavailable,
                includeGlobalState: includeGlobalState,
                indices: indices,
                metadata: metadata,
                partial: partial
            )
        )
    }

    public func delete(masterTimeout: String? = nil, waitForCompletion: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.snapshot.delete(
            repository: self.repository,
            snapshot: self.snapshot,
            ElasticElasticsearchContracts6.Snapshot.Request.DeleteRepositorySnapshotQuery(masterTimeout: masterTimeout, waitForCompletion: waitForCompletion)
        )
    }

    public func restore(
        masterTimeout: String? = nil,
        waitForCompletion: Bool? = nil,
        featureStates: [String]? = nil,
        ignoreIndexSettings: [String]? = nil,
        ignoreUnavailable: Bool? = nil,
        includeAliases: Bool? = nil,
        includeGlobalState: Bool? = nil,
        indexSettings: Elastic.Elasticsearch.IndicesIndexSettings? = nil,
        indices: Elastic.Elasticsearch.Indices? = nil,
        partial: Bool? = nil,
        renamePattern: String? = nil,
        renameReplacement: String? = nil,
        restoreOverExisting: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Snapshot.Reply.Restore {
        try await self.contract.snapshot.restore(
            repository: self.repository,
            snapshot: self.snapshot,
            ElasticElasticsearchContracts6.Snapshot.Request.RestoreQuery(masterTimeout: masterTimeout, waitForCompletion: waitForCompletion),
            ElasticElasticsearchContracts6.Snapshot.Request.Restore(
                featureStates: featureStates,
                ignoreIndexSettings: ignoreIndexSettings,
                ignoreUnavailable: ignoreUnavailable,
                includeAliases: includeAliases,
                includeGlobalState: includeGlobalState,
                indexSettings: indexSettings,
                indices: indices,
                partial: partial,
                renamePattern: renamePattern,
                renameReplacement: renameReplacement,
                restoreOverExisting: restoreOverExisting
            )
        )
    }
}
