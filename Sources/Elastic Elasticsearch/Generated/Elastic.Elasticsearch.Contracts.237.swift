public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Item.Ccr {
    public struct Follow: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Ccr {
    public var follow: Elastic.Elasticsearch.Path.Item.Ccr.Follow { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Ccr.Follow {
    public func replace(
        leaderIndex: String,
        remoteCluster: String,
        masterTimeout: String? = nil,
        waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil,
        dataStreamName: String? = nil,
        maxOutstandingReadRequests: Int64? = nil,
        maxOutstandingWriteRequests: Int64? = nil,
        maxReadRequestOperationCount: Int64? = nil,
        maxReadRequestSize: Elastic.Elasticsearch.ByteSize? = nil,
        maxRetryDelay: Elastic.Elasticsearch.Duration? = nil,
        maxWriteBufferCount: Int64? = nil,
        maxWriteBufferSize: Elastic.Elasticsearch.ByteSize? = nil,
        maxWriteRequestOperationCount: Int64? = nil,
        maxWriteRequestSize: Elastic.Elasticsearch.ByteSize? = nil,
        readPollTimeout: Elastic.Elasticsearch.Duration? = nil,
        settings: Elastic.Elasticsearch.IndicesIndexSettings? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Ccr.Follow.Reply.Replace {
        try await self.contract.ccr.follow.replace(
            index: self.index,
            ElasticElasticsearchContracts1.Ccr.Follow.Request.ReplaceQuery(masterTimeout: masterTimeout, waitForActiveShards: waitForActiveShards),
            ElasticElasticsearchContracts1.Ccr.Follow.Request.Replace(
                leaderIndex: leaderIndex,
                remoteCluster: remoteCluster,
                dataStreamName: dataStreamName,
                maxOutstandingReadRequests: maxOutstandingReadRequests,
                maxOutstandingWriteRequests: maxOutstandingWriteRequests,
                maxReadRequestOperationCount: maxReadRequestOperationCount,
                maxReadRequestSize: maxReadRequestSize,
                maxRetryDelay: maxRetryDelay,
                maxWriteBufferCount: maxWriteBufferCount,
                maxWriteBufferSize: maxWriteBufferSize,
                maxWriteRequestOperationCount: maxWriteRequestOperationCount,
                maxWriteRequestSize: maxWriteRequestSize,
                readPollTimeout: readPollTimeout,
                settings: settings
            )
        )
    }
}
