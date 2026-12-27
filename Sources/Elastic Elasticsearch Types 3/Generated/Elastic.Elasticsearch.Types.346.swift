public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotReadOnlyUrlRepositorySettings: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var chunkSize: Elastic.Elasticsearch.ByteSize?
        public var compress: Bool?
        public var maxRestoreBytesPerSec: Elastic.Elasticsearch.ByteSize?
        public var maxSnapshotBytesPerSec: Elastic.Elasticsearch.ByteSize?
        public var httpMaxRetries: Int64?
        public var httpSocketTimeout: Elastic.Elasticsearch.Duration?
        public var maxNumberOfSnapshots: Int64?

        public init(
            url: String,
            chunkSize: Elastic.Elasticsearch.ByteSize? = nil,
            compress: Bool? = nil,
            maxRestoreBytesPerSec: Elastic.Elasticsearch.ByteSize? = nil,
            maxSnapshotBytesPerSec: Elastic.Elasticsearch.ByteSize? = nil,
            httpMaxRetries: Int64? = nil,
            httpSocketTimeout: Elastic.Elasticsearch.Duration? = nil,
            maxNumberOfSnapshots: Int64? = nil
        ) {
            self.url = url
            self.chunkSize = chunkSize
            self.compress = compress
            self.maxRestoreBytesPerSec = maxRestoreBytesPerSec
            self.maxSnapshotBytesPerSec = maxSnapshotBytesPerSec
            self.httpMaxRetries = httpMaxRetries
            self.httpSocketTimeout = httpSocketTimeout
            self.maxNumberOfSnapshots = maxNumberOfSnapshots
        }
    }
}
