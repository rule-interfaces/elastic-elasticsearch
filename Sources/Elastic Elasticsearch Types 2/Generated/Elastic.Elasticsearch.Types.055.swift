import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrometheusMetadataMetricMetadata: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var help: String
        public var unit: String

        public init(type: String, help: String, unit: String) {
            self.type = type
            self.help = help
            self.unit = unit
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrometheusQueryResult: Hashable, Sendable, JSON.Coded {
        @Named("resultType")
        public var resultType: String
        public var result: [JSON]

        public init(resultType: String, result: [JSON]) {
            self.resultType = resultType
            self.result = result
        }
    }
}
