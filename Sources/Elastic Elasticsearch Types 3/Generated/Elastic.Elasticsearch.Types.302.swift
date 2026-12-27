public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesSlowlogTresholdLevels: Hashable, Sendable, JSON.Coded {
        public var warn: Elastic.Elasticsearch.Duration?
        public var info: Elastic.Elasticsearch.Duration?
        public var debug: Elastic.Elasticsearch.Duration?
        public var trace: Elastic.Elasticsearch.Duration?

        public init(
            warn: Elastic.Elasticsearch.Duration? = nil,
            info: Elastic.Elasticsearch.Duration? = nil,
            debug: Elastic.Elasticsearch.Duration? = nil,
            trace: Elastic.Elasticsearch.Duration? = nil
        ) {
            self.warn = warn
            self.info = info
            self.debug = debug
            self.trace = trace
        }
    }
}
