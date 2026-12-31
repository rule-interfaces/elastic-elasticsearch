public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Item.Ccr {
    public struct ResumeFollow: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Ccr {
    public var resumeFollow: Elastic.Elasticsearch.Path.Item.Ccr.ResumeFollow { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Ccr.ResumeFollow {
    public func callAsFunction(
        masterTimeout: String? = nil,
        maxOutstandingReadRequests: Int64? = nil,
        maxOutstandingWriteRequests: Int64? = nil,
        maxReadRequestOperationCount: Int64? = nil,
        maxReadRequestSize: String? = nil,
        maxRetryDelay: Elastic.Elasticsearch.Duration? = nil,
        maxWriteBufferCount: Int64? = nil,
        maxWriteBufferSize: String? = nil,
        maxWriteRequestOperationCount: Int64? = nil,
        maxWriteRequestSize: String? = nil,
        readPollTimeout: Elastic.Elasticsearch.Duration? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ccr.resumeFollow(
            index: self.index,
            ElasticElasticsearchContracts1.Ccr.ResumeFollow.RequestValues.CallAsFunctionQuery(masterTimeout: masterTimeout),
            ElasticElasticsearchContracts1.Ccr.ResumeFollow.RequestValues.CallAsFunction(
                maxOutstandingReadRequests: maxOutstandingReadRequests,
                maxOutstandingWriteRequests: maxOutstandingWriteRequests,
                maxReadRequestOperationCount: maxReadRequestOperationCount,
                maxReadRequestSize: maxReadRequestSize,
                maxRetryDelay: maxRetryDelay,
                maxWriteBufferCount: maxWriteBufferCount,
                maxWriteBufferSize: maxWriteBufferSize,
                maxWriteRequestOperationCount: maxWriteRequestOperationCount,
                maxWriteRequestSize: maxWriteRequestSize,
                readPollTimeout: readPollTimeout
            )
        )
    }
}
