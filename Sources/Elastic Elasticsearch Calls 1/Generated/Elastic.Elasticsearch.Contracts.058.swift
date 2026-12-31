public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch.Path.Ccr.AutoFollow {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.Ccr.AutoFollow {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.Ccr.AutoFollow.Item { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.Ccr.AutoFollow.Item {
    public func get(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Ccr.AutoFollow.Reply.GetName {
        try await self.contract.ccr.autoFollow.get(name: self.name, ElasticElasticsearchContracts1.Ccr.AutoFollow.Request.GetNameQuery(masterTimeout: masterTimeout))
    }

    public func replace(
        remoteCluster: String,
        masterTimeout: String? = nil,
        followIndexPattern: String? = nil,
        leaderIndexPatterns: [String]? = nil,
        leaderIndexExclusionPatterns: [String]? = nil,
        maxOutstandingReadRequests: Int64? = nil,
        settings: [String: JSON]? = nil,
        maxOutstandingWriteRequests: Int64? = nil,
        readPollTimeout: Elastic.Elasticsearch.Duration? = nil,
        maxReadRequestOperationCount: Int64? = nil,
        maxReadRequestSize: Elastic.Elasticsearch.ByteSize? = nil,
        maxRetryDelay: Elastic.Elasticsearch.Duration? = nil,
        maxWriteBufferCount: Int64? = nil,
        maxWriteBufferSize: Elastic.Elasticsearch.ByteSize? = nil,
        maxWriteRequestOperationCount: Int64? = nil,
        maxWriteRequestSize: Elastic.Elasticsearch.ByteSize? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ccr.autoFollow.replace(
            name: self.name,
            ElasticElasticsearchContracts1.Ccr.AutoFollow.Request.ReplaceQuery(masterTimeout: masterTimeout),
            ElasticElasticsearchContracts1.Ccr.AutoFollow.Request.Replace(
                remoteCluster: remoteCluster,
                followIndexPattern: followIndexPattern,
                leaderIndexPatterns: leaderIndexPatterns,
                leaderIndexExclusionPatterns: leaderIndexExclusionPatterns,
                maxOutstandingReadRequests: maxOutstandingReadRequests,
                settings: settings,
                maxOutstandingWriteRequests: maxOutstandingWriteRequests,
                readPollTimeout: readPollTimeout,
                maxReadRequestOperationCount: maxReadRequestOperationCount,
                maxReadRequestSize: maxReadRequestSize,
                maxRetryDelay: maxRetryDelay,
                maxWriteBufferCount: maxWriteBufferCount,
                maxWriteBufferSize: maxWriteBufferSize,
                maxWriteRequestOperationCount: maxWriteRequestOperationCount,
                maxWriteRequestSize: maxWriteRequestSize
            )
        )
    }

    public func delete(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ccr.autoFollow.delete(name: self.name, ElasticElasticsearchContracts1.Ccr.AutoFollow.Request.DeleteQuery(masterTimeout: masterTimeout))
    }

    public func pause(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ccr.autoFollow.pause(name: self.name, ElasticElasticsearchContracts1.Ccr.AutoFollow.Request.PauseQuery(masterTimeout: masterTimeout))
    }

    public func resume(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ccr.autoFollow.resume(name: self.name, ElasticElasticsearchContracts1.Ccr.AutoFollow.Request.ResumeQuery(masterTimeout: masterTimeout))
    }
}
