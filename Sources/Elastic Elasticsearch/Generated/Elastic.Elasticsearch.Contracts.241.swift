public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import JSON

extension Elastic.Elasticsearch.Path {
    public struct Repository: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let repository: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func repository(_ repository: String) -> Elastic.Elasticsearch.Path.Repository { .init(contract: contract, repository: repository) }
}

extension Elastic.Elasticsearch.Path.Repository {
    public func cleanup(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Snapshot.Reply.Cleanup {
        try await self.contract.snapshot.cleanup(repository: self.repository, ElasticElasticsearchContracts6.Snapshot.Request.CleanupQuery(masterTimeout: masterTimeout, timeout: timeout))
    }

    public func get(local: Bool? = nil, masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SnapshotRepository] {
        try await self.contract.snapshot.get(repository: self.repository, ElasticElasticsearchContracts6.Snapshot.Request.GetRepositoryQuery(local: local, masterTimeout: masterTimeout))
    }

    public func post(
        _ query: ElasticElasticsearchContracts6.Snapshot.Request.PostRepositoryQuery,
        _ request: Elastic.Elasticsearch.SnapshotRepository
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.snapshot.post(repository: self.repository, query, request)
    }

    public func replace(
        _ query: ElasticElasticsearchContracts6.Snapshot.Request.ReplaceRepositoryQuery,
        _ request: Elastic.Elasticsearch.SnapshotRepository
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.snapshot.replace(repository: self.repository, query, request)
    }

    public func delete(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.snapshot.delete(repository: self.repository, ElasticElasticsearchContracts6.Snapshot.Request.DeleteRepositoryQuery(masterTimeout: masterTimeout, timeout: timeout))
    }

    public func analyze(
        blobCount: Int64? = nil,
        checkOverwriteProtection: Bool? = nil,
        concurrency: Int64? = nil,
        detailed: Bool? = nil,
        earlyReadNodeCount: Int64? = nil,
        maxBlobSize: Elastic.Elasticsearch.ByteSizeForm? = nil,
        maxTotalDataSize: Elastic.Elasticsearch.ByteSizeForm? = nil,
        rareActionProbability: Double? = nil,
        rarelyAbortWrites: Bool? = nil,
        readNodeCount: Int64? = nil,
        registerOperationCount: Int64? = nil,
        seed: Int64? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Snapshot.Reply.Analyze {
        try await self.contract.snapshot.analyze(
            repository: self.repository,
            ElasticElasticsearchContracts6.Snapshot.Request.AnalyzeQuery(
                blobCount: blobCount,
                checkOverwriteProtection: checkOverwriteProtection,
                concurrency: concurrency,
                detailed: detailed,
                earlyReadNodeCount: earlyReadNodeCount,
                maxBlobSize: maxBlobSize,
                maxTotalDataSize: maxTotalDataSize,
                rareActionProbability: rareActionProbability,
                rarelyAbortWrites: rarelyAbortWrites,
                readNodeCount: readNodeCount,
                registerOperationCount: registerOperationCount,
                seed: seed,
                timeout: timeout
            )
        )
    }

    public func verifyIntegrity(
        blobThreadPoolConcurrency: Int64? = nil,
        indexSnapshotVerificationConcurrency: Int64? = nil,
        indexVerificationConcurrency: Int64? = nil,
        maxBytesPerSec: String? = nil,
        maxFailedShardSnapshots: Int64? = nil,
        metaThreadPoolConcurrency: Int64? = nil,
        snapshotVerificationConcurrency: Int64? = nil,
        verifyBlobContents: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> JSON {
        try await self.contract.snapshot.verifyIntegrity(
            repository: self.repository,
            ElasticElasticsearchContracts6.Snapshot.Request.VerifyIntegrityQuery(
                blobThreadPoolConcurrency: blobThreadPoolConcurrency,
                indexSnapshotVerificationConcurrency: indexSnapshotVerificationConcurrency,
                indexVerificationConcurrency: indexVerificationConcurrency,
                maxBytesPerSec: maxBytesPerSec,
                maxFailedShardSnapshots: maxFailedShardSnapshots,
                metaThreadPoolConcurrency: metaThreadPoolConcurrency,
                snapshotVerificationConcurrency: snapshotVerificationConcurrency,
                verifyBlobContents: verifyBlobContents
            )
        )
    }

    public func verify(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Snapshot.Reply.Verify {
        try await self.contract.snapshot.verify(repository: self.repository, ElasticElasticsearchContracts6.Snapshot.Request.VerifyQuery(masterTimeout: masterTimeout, timeout: timeout))
    }
}
