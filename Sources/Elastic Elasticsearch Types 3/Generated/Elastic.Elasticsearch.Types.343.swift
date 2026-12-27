public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotGcsRepositorySettings: Hashable, Sendable, JSON.Coded {
        public var bucket: String
        public var chunkSize: Elastic.Elasticsearch.ByteSize?
        public var compress: Bool?
        public var maxRestoreBytesPerSec: Elastic.Elasticsearch.ByteSize?
        public var maxSnapshotBytesPerSec: Elastic.Elasticsearch.ByteSize?
        public var applicationName: String?
        public var basePath: String?
        public var client: String?
        public var readonly: Bool?

        public init(
            bucket: String,
            chunkSize: Elastic.Elasticsearch.ByteSize? = nil,
            compress: Bool? = nil,
            maxRestoreBytesPerSec: Elastic.Elasticsearch.ByteSize? = nil,
            maxSnapshotBytesPerSec: Elastic.Elasticsearch.ByteSize? = nil,
            applicationName: String? = nil,
            basePath: String? = nil,
            client: String? = nil,
            readonly: Bool? = nil
        ) {
            self.bucket = bucket
            self.chunkSize = chunkSize
            self.compress = compress
            self.maxRestoreBytesPerSec = maxRestoreBytesPerSec
            self.maxSnapshotBytesPerSec = maxSnapshotBytesPerSec
            self.applicationName = applicationName
            self.basePath = basePath
            self.client = client
            self.readonly = readonly
        }
    }
}
