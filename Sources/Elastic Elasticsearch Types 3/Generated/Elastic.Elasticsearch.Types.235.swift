public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollupHistogramGrouping: Hashable, Sendable, JSON.Coded {
        public var fields: Elastic.Elasticsearch.Fields
        public var interval: Int64

        public init(fields: Elastic.Elasticsearch.Fields, interval: Int64) {
            self.fields = fields
            self.interval = interval
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollupTermsGrouping: Hashable, Sendable, JSON.Coded {
        public var fields: Elastic.Elasticsearch.Fields

        public init(fields: Elastic.Elasticsearch.Fields) {
            self.fields = fields
        }
    }
}
