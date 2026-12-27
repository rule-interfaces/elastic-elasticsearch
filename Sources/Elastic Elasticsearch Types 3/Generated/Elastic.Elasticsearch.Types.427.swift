public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeInfoIngestInfo: Hashable, Sendable, JSON.Coded {
        public var downloader: Elastic.Elasticsearch.NodesInfoNodeInfoIngestDownloader

        public init(downloader: Elastic.Elasticsearch.NodesInfoNodeInfoIngestDownloader) {
            self.downloader = downloader
        }
    }
}
