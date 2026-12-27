public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotAzureRepositorySettings: Hashable, Sendable, JSON.Coded {
        public var chunkSize: Elastic.Elasticsearch.ByteSize?
        public var compress: Bool?
        public var maxRestoreBytesPerSec: Elastic.Elasticsearch.ByteSize?
        public var maxSnapshotBytesPerSec: Elastic.Elasticsearch.ByteSize?
        public var basePath: String?
        public var client: String?
        public var container: String?
        public var dataAccessTier: String?
        public var deleteObjectsMaxSize: Int64?
        public var locationMode: String?
        public var maxConcurrentBatchDeletes: Int64?
        public var metadataAccessTier: String?
        public var readonly: Bool?

        public init(
            chunkSize: Elastic.Elasticsearch.ByteSize? = nil,
            compress: Bool? = nil,
            maxRestoreBytesPerSec: Elastic.Elasticsearch.ByteSize? = nil,
            maxSnapshotBytesPerSec: Elastic.Elasticsearch.ByteSize? = nil,
            basePath: String? = nil,
            client: String? = nil,
            container: String? = nil,
            dataAccessTier: String? = nil,
            deleteObjectsMaxSize: Int64? = nil,
            locationMode: String? = nil,
            maxConcurrentBatchDeletes: Int64? = nil,
            metadataAccessTier: String? = nil,
            readonly: Bool? = nil
        ) {
            self.chunkSize = chunkSize
            self.compress = compress
            self.maxRestoreBytesPerSec = maxRestoreBytesPerSec
            self.maxSnapshotBytesPerSec = maxSnapshotBytesPerSec
            self.basePath = basePath
            self.client = client
            self.container = container
            self.dataAccessTier = dataAccessTier
            self.deleteObjectsMaxSize = deleteObjectsMaxSize
            self.locationMode = locationMode
            self.maxConcurrentBatchDeletes = maxConcurrentBatchDeletes
            self.metadataAccessTier = metadataAccessTier
            self.readonly = readonly
        }
    }
}
