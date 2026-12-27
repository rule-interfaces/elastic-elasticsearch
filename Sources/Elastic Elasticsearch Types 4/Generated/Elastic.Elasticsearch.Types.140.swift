public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcrShardStats: Hashable, Sendable, JSON.Coded {
        public var bytesRead: Int64
        public var failedReadRequests: Int64
        public var failedWriteRequests: Int64
        public var followerAliasesVersion: Int64
        public var followerGlobalCheckpoint: Int64
        public var followerIndex: String
        public var followerMappingVersion: Int64
        public var followerMaxSeqNo: Int64
        public var followerSettingsVersion: Int64
        public var lastRequestedSeqNo: Int64
        public var leaderGlobalCheckpoint: Int64
        public var leaderIndex: String
        public var leaderMaxSeqNo: Int64
        public var operationsRead: Int64
        public var operationsWritten: Int64
        public var outstandingReadRequests: Int64
        public var outstandingWriteRequests: Int64
        public var readExceptions: [Elastic.Elasticsearch.CcrReadException]
        public var remoteCluster: String
        public var shardId: Int64
        public var successfulReadRequests: Int64
        public var successfulWriteRequests: Int64
        public var timeSinceLastReadMillis: Int64
        public var totalReadRemoteExecTimeMillis: Int64
        public var totalReadTimeMillis: Int64
        public var totalWriteTimeMillis: Int64
        public var writeBufferOperationCount: Int64
        public var writeBufferSizeInBytes: Elastic.Elasticsearch.ByteSize
        public var fatalException: Elastic.Elasticsearch.ErrorCause?
        public var timeSinceLastRead: Elastic.Elasticsearch.Duration?
        public var totalReadRemoteExecTime: Elastic.Elasticsearch.Duration?
        public var totalReadTime: Elastic.Elasticsearch.Duration?
        public var totalWriteTime: Elastic.Elasticsearch.Duration?

        public init(
            bytesRead: Int64,
            failedReadRequests: Int64,
            failedWriteRequests: Int64,
            followerAliasesVersion: Int64,
            followerGlobalCheckpoint: Int64,
            followerIndex: String,
            followerMappingVersion: Int64,
            followerMaxSeqNo: Int64,
            followerSettingsVersion: Int64,
            lastRequestedSeqNo: Int64,
            leaderGlobalCheckpoint: Int64,
            leaderIndex: String,
            leaderMaxSeqNo: Int64,
            operationsRead: Int64,
            operationsWritten: Int64,
            outstandingReadRequests: Int64,
            outstandingWriteRequests: Int64,
            readExceptions: [Elastic.Elasticsearch.CcrReadException],
            remoteCluster: String,
            shardId: Int64,
            successfulReadRequests: Int64,
            successfulWriteRequests: Int64,
            timeSinceLastReadMillis: Int64,
            totalReadRemoteExecTimeMillis: Int64,
            totalReadTimeMillis: Int64,
            totalWriteTimeMillis: Int64,
            writeBufferOperationCount: Int64,
            writeBufferSizeInBytes: Elastic.Elasticsearch.ByteSize,
            fatalException: Elastic.Elasticsearch.ErrorCause? = nil,
            timeSinceLastRead: Elastic.Elasticsearch.Duration? = nil,
            totalReadRemoteExecTime: Elastic.Elasticsearch.Duration? = nil,
            totalReadTime: Elastic.Elasticsearch.Duration? = nil,
            totalWriteTime: Elastic.Elasticsearch.Duration? = nil
        ) {
            self.bytesRead = bytesRead
            self.failedReadRequests = failedReadRequests
            self.failedWriteRequests = failedWriteRequests
            self.followerAliasesVersion = followerAliasesVersion
            self.followerGlobalCheckpoint = followerGlobalCheckpoint
            self.followerIndex = followerIndex
            self.followerMappingVersion = followerMappingVersion
            self.followerMaxSeqNo = followerMaxSeqNo
            self.followerSettingsVersion = followerSettingsVersion
            self.lastRequestedSeqNo = lastRequestedSeqNo
            self.leaderGlobalCheckpoint = leaderGlobalCheckpoint
            self.leaderIndex = leaderIndex
            self.leaderMaxSeqNo = leaderMaxSeqNo
            self.operationsRead = operationsRead
            self.operationsWritten = operationsWritten
            self.outstandingReadRequests = outstandingReadRequests
            self.outstandingWriteRequests = outstandingWriteRequests
            self.readExceptions = readExceptions
            self.remoteCluster = remoteCluster
            self.shardId = shardId
            self.successfulReadRequests = successfulReadRequests
            self.successfulWriteRequests = successfulWriteRequests
            self.timeSinceLastReadMillis = timeSinceLastReadMillis
            self.totalReadRemoteExecTimeMillis = totalReadRemoteExecTimeMillis
            self.totalReadTimeMillis = totalReadTimeMillis
            self.totalWriteTimeMillis = totalWriteTimeMillis
            self.writeBufferOperationCount = writeBufferOperationCount
            self.writeBufferSizeInBytes = writeBufferSizeInBytes
            self.fatalException = fatalException
            self.timeSinceLastRead = timeSinceLastRead
            self.totalReadRemoteExecTime = totalReadRemoteExecTime
            self.totalReadTime = totalReadTime
            self.totalWriteTime = totalWriteTime
        }
    }
}
