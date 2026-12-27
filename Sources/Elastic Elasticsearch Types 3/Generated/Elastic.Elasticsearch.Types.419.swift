public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IlmDownsampleAction: Hashable, Sendable, JSON.Coded {
        public var fixedInterval: String
        public var waitTimeout: Elastic.Elasticsearch.Duration?

        public init(fixedInterval: String, waitTimeout: Elastic.Elasticsearch.Duration? = nil) {
            self.fixedInterval = fixedInterval
            self.waitTimeout = waitTimeout
        }
    }
}
