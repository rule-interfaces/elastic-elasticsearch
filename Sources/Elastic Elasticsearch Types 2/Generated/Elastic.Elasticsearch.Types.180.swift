public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrometheusQueryExemplarsExemplar: Hashable, Sendable, JSON.Coded {
        public var labels: [String: String]
        public var value: String
        public var timestamp: Double

        public init(labels: [String: String], value: String, timestamp: Double) {
            self.labels = labels
            self.value = value
            self.timestamp = timestamp
        }
    }
}
