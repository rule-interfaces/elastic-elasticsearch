public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotRepositoryAnalyzeSummaryInfo: Hashable, Sendable, JSON.Coded {
        public var read: Elastic.Elasticsearch.SnapshotRepositoryAnalyzeReadSummaryInfo
        public var write: Elastic.Elasticsearch.SnapshotRepositoryAnalyzeWriteSummaryInfo

        public init(read: Elastic.Elasticsearch.SnapshotRepositoryAnalyzeReadSummaryInfo, write: Elastic.Elasticsearch.SnapshotRepositoryAnalyzeWriteSummaryInfo) {
            self.read = read
            self.write = write
        }
    }
}
