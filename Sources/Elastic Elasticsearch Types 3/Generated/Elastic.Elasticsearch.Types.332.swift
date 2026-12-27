public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlRunningStateSearchInterval: Hashable, Sendable, JSON.Coded {
        public var endMs: Int64
        public var startMs: Int64
        public var end: Elastic.Elasticsearch.Duration?
        public var start: Elastic.Elasticsearch.Duration?

        public init(endMs: Int64, startMs: Int64, end: Elastic.Elasticsearch.Duration? = nil, start: Elastic.Elasticsearch.Duration? = nil) {
            self.endMs = endMs
            self.startMs = startMs
            self.end = end
            self.start = start
        }
    }
}
