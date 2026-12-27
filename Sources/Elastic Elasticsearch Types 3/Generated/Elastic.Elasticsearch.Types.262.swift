public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsBucketCorrelationFunction: Hashable, Sendable, JSON.Coded {
        public var countCorrelation: Elastic.Elasticsearch.AggregationsBucketCorrelationFunctionCountCorrelation

        public init(countCorrelation: Elastic.Elasticsearch.AggregationsBucketCorrelationFunctionCountCorrelation) {
            self.countCorrelation = countCorrelation
        }
    }
}
