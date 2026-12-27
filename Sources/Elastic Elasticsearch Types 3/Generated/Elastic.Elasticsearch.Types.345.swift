public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotSharedFileSystemRepositorySettings: Hashable, Sendable, JSON.Coded {
        public var location: String
        public var chunkSize: Elastic.Elasticsearch.ByteSize?
        public var compress: Bool?
        public var maxRestoreBytesPerSec: Elastic.Elasticsearch.ByteSize?
        public var maxSnapshotBytesPerSec: Elastic.Elasticsearch.ByteSize?
        public var maxNumberOfSnapshots: Int64?
        public var readonly: Bool?

        public init(
            location: String,
            chunkSize: Elastic.Elasticsearch.ByteSize? = nil,
            compress: Bool? = nil,
            maxRestoreBytesPerSec: Elastic.Elasticsearch.ByteSize? = nil,
            maxSnapshotBytesPerSec: Elastic.Elasticsearch.ByteSize? = nil,
            maxNumberOfSnapshots: Int64? = nil,
            readonly: Bool? = nil
        ) {
            self.location = location
            self.chunkSize = chunkSize
            self.compress = compress
            self.maxRestoreBytesPerSec = maxRestoreBytesPerSec
            self.maxSnapshotBytesPerSec = maxSnapshotBytesPerSec
            self.maxNumberOfSnapshots = maxNumberOfSnapshots
            self.readonly = readonly
        }
    }
}
