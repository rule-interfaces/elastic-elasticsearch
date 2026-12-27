public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesSettingsAnalyze: Hashable, Sendable, JSON.Coded {
        public var maxTokenCount: Elastic.Elasticsearch.Stringifiedinteger?

        public init(maxTokenCount: Elastic.Elasticsearch.Stringifiedinteger? = nil) {
            self.maxTokenCount = maxTokenCount
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesSettingsQueryString: Hashable, Sendable, JSON.Coded {
        public var lenient: Elastic.Elasticsearch.Stringifiedboolean

        public init(lenient: Elastic.Elasticsearch.Stringifiedboolean) {
            self.lenient = lenient
        }
    }
}
