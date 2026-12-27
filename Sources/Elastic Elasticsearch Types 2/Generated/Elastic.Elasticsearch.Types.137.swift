public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcrFollowInfoFollowerIndexParameters: Hashable, Sendable, JSON.Coded {
        public var maxOutstandingReadRequests: Int64?
        public var maxOutstandingWriteRequests: Int64?
        public var maxReadRequestOperationCount: Int64?
        public var maxReadRequestSize: Elastic.Elasticsearch.ByteSize?
        public var maxRetryDelay: Elastic.Elasticsearch.Duration?
        public var maxWriteBufferCount: Int64?
        public var maxWriteBufferSize: Elastic.Elasticsearch.ByteSize?
        public var maxWriteRequestOperationCount: Int64?
        public var maxWriteRequestSize: Elastic.Elasticsearch.ByteSize?
        public var readPollTimeout: Elastic.Elasticsearch.Duration?

        public init(
            maxOutstandingReadRequests: Int64? = nil,
            maxOutstandingWriteRequests: Int64? = nil,
            maxReadRequestOperationCount: Int64? = nil,
            maxReadRequestSize: Elastic.Elasticsearch.ByteSize? = nil,
            maxRetryDelay: Elastic.Elasticsearch.Duration? = nil,
            maxWriteBufferCount: Int64? = nil,
            maxWriteBufferSize: Elastic.Elasticsearch.ByteSize? = nil,
            maxWriteRequestOperationCount: Int64? = nil,
            maxWriteRequestSize: Elastic.Elasticsearch.ByteSize? = nil,
            readPollTimeout: Elastic.Elasticsearch.Duration? = nil
        ) {
            self.maxOutstandingReadRequests = maxOutstandingReadRequests
            self.maxOutstandingWriteRequests = maxOutstandingWriteRequests
            self.maxReadRequestOperationCount = maxReadRequestOperationCount
            self.maxReadRequestSize = maxReadRequestSize
            self.maxRetryDelay = maxRetryDelay
            self.maxWriteBufferCount = maxWriteBufferCount
            self.maxWriteBufferSize = maxWriteBufferSize
            self.maxWriteRequestOperationCount = maxWriteRequestOperationCount
            self.maxWriteRequestSize = maxWriteRequestSize
            self.readPollTimeout = readPollTimeout
        }
    }
}
