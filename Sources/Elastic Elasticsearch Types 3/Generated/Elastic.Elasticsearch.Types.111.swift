import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrometheusQueryExemplarsExemplarSeries: Hashable, Sendable, JSON.Coded {
        @Named("seriesLabels")
        public var seriesLabels: [String: String]
        public var exemplars: [Elastic.Elasticsearch.PrometheusQueryExemplarsExemplar]

        public init(seriesLabels: [String: String], exemplars: [Elastic.Elasticsearch.PrometheusQueryExemplarsExemplar]) {
            self.seriesLabels = seriesLabels
            self.exemplars = exemplars
        }
    }
}
