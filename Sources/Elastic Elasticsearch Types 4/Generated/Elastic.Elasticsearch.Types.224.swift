public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotRepositoryAnalyzeBlobDetails: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var overwritten: Bool
        public var readEarly: Bool
        public var readEnd: Int64
        public var readStart: Int64
        public var reads: Elastic.Elasticsearch.SnapshotRepositoryAnalyzeReadBlobDetails
        public var size: Elastic.Elasticsearch.ByteSize
        public var sizeBytes: Int64

        public init(
            name: String,
            overwritten: Bool,
            readEarly: Bool,
            readEnd: Int64,
            readStart: Int64,
            reads: Elastic.Elasticsearch.SnapshotRepositoryAnalyzeReadBlobDetails,
            size: Elastic.Elasticsearch.ByteSize,
            sizeBytes: Int64
        ) {
            self.name = name
            self.overwritten = overwritten
            self.readEarly = readEarly
            self.readEnd = readEnd
            self.readStart = readStart
            self.reads = reads
            self.size = size
            self.sizeBytes = sizeBytes
        }
    }
}
