public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesClusterAppliedStats: Hashable, Sendable, JSON.Coded {
        public var recordings: [Elastic.Elasticsearch.NodesRecording]?

        public init(recordings: [Elastic.Elasticsearch.NodesRecording]? = nil) {
            self.recordings = recordings
        }
    }
}
