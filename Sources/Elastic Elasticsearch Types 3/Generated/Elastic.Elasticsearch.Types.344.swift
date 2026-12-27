import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotS3RepositorySettings: Hashable, Sendable, JSON.Coded {
        public var bucket: String
        public var chunkSize: Elastic.Elasticsearch.ByteSize?
        public var compress: Bool?
        public var maxRestoreBytesPerSec: Elastic.Elasticsearch.ByteSize?
        public var maxSnapshotBytesPerSec: Elastic.Elasticsearch.ByteSize?
        public var basePath: String?
        public var bufferSize: Elastic.Elasticsearch.ByteSize?
        public var cannedAcl: String?
        public var client: String?
        public var deleteObjectsMaxSize: Int64?
        public var getRegisterRetryDelay: Elastic.Elasticsearch.Duration?
        public var maxMultipartParts: Int64?
        public var maxMultipartUploadCleanupSize: Int64?
        public var readonly: Bool?
        public var serverSideEncryption: Bool?
        public var storageClass: String?
        @Named("throttled_delete_retry.delay_increment")
        public var throttledDeleteRetryDelayIncrement: Elastic.Elasticsearch.Duration?
        @Named("throttled_delete_retry.maximum_delay")
        public var throttledDeleteRetryMaximumDelay: Elastic.Elasticsearch.Duration?
        @Named("throttled_delete_retry.maximum_number_of_retries")
        public var throttledDeleteRetryMaximumNumberOfRetries: Int64?

        public init(
            bucket: String,
            chunkSize: Elastic.Elasticsearch.ByteSize? = nil,
            compress: Bool? = nil,
            maxRestoreBytesPerSec: Elastic.Elasticsearch.ByteSize? = nil,
            maxSnapshotBytesPerSec: Elastic.Elasticsearch.ByteSize? = nil,
            basePath: String? = nil,
            bufferSize: Elastic.Elasticsearch.ByteSize? = nil,
            cannedAcl: String? = nil,
            client: String? = nil,
            deleteObjectsMaxSize: Int64? = nil,
            getRegisterRetryDelay: Elastic.Elasticsearch.Duration? = nil,
            maxMultipartParts: Int64? = nil,
            maxMultipartUploadCleanupSize: Int64? = nil,
            readonly: Bool? = nil,
            serverSideEncryption: Bool? = nil,
            storageClass: String? = nil,
            throttledDeleteRetryDelayIncrement: Elastic.Elasticsearch.Duration? = nil,
            throttledDeleteRetryMaximumDelay: Elastic.Elasticsearch.Duration? = nil,
            throttledDeleteRetryMaximumNumberOfRetries: Int64? = nil
        ) {
            self.bucket = bucket
            self.chunkSize = chunkSize
            self.compress = compress
            self.maxRestoreBytesPerSec = maxRestoreBytesPerSec
            self.maxSnapshotBytesPerSec = maxSnapshotBytesPerSec
            self.basePath = basePath
            self.bufferSize = bufferSize
            self.cannedAcl = cannedAcl
            self.client = client
            self.deleteObjectsMaxSize = deleteObjectsMaxSize
            self.getRegisterRetryDelay = getRegisterRetryDelay
            self.maxMultipartParts = maxMultipartParts
            self.maxMultipartUploadCleanupSize = maxMultipartUploadCleanupSize
            self.readonly = readonly
            self.serverSideEncryption = serverSideEncryption
            self.storageClass = storageClass
            self.throttledDeleteRetryDelayIncrement = throttledDeleteRetryDelayIncrement
            self.throttledDeleteRetryMaximumDelay = throttledDeleteRetryMaximumDelay
            self.throttledDeleteRetryMaximumNumberOfRetries = throttledDeleteRetryMaximumNumberOfRetries
        }
    }
}
