public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsInferenceAggregate: Hashable, Sendable, JSON.Coded {
        public var meta: [String: JSON]?
        public var value: Elastic.Elasticsearch.FieldValue?
        public var featureImportance: [Elastic.Elasticsearch.AggregationsInferenceFeatureImportance]?
        public var topClasses: [Elastic.Elasticsearch.AggregationsInferenceTopClassEntry]?
        public var warning: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            meta: [String: JSON]? = nil,
            value: Elastic.Elasticsearch.FieldValue? = nil,
            featureImportance: [Elastic.Elasticsearch.AggregationsInferenceFeatureImportance]? = nil,
            topClasses: [Elastic.Elasticsearch.AggregationsInferenceTopClassEntry]? = nil,
            warning: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.meta = meta
            self.value = value
            self.featureImportance = featureImportance
            self.topClasses = topClasses
            self.warning = warning
            self.additional = additional
        }
    }
}
