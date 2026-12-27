public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EsqlTableValuesContainer: Hashable, Sendable, JSON.Coded {
        public var integer: [Elastic.Elasticsearch.EsqlTableValuesIntegerValue]?
        public var keyword: [Elastic.Elasticsearch.EsqlTableValuesKeywordValue]?
        public var long: [Elastic.Elasticsearch.EsqlTableValuesLongValue]?
        public var double: [Elastic.Elasticsearch.EsqlTableValuesLongDouble]?

        public init(
            integer: [Elastic.Elasticsearch.EsqlTableValuesIntegerValue]? = nil,
            keyword: [Elastic.Elasticsearch.EsqlTableValuesKeywordValue]? = nil,
            long: [Elastic.Elasticsearch.EsqlTableValuesLongValue]? = nil,
            double: [Elastic.Elasticsearch.EsqlTableValuesLongDouble]? = nil
        ) {
            self.integer = integer
            self.keyword = keyword
            self.long = long
            self.double = double
        }
    }
}
