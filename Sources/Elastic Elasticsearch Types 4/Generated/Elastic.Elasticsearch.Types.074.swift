public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeAnalysisContainer: Hashable, Sendable, JSON.Coded {
        public var classification: Elastic.Elasticsearch.MlDataframeAnalysisClassification?
        public var outlierDetection: Elastic.Elasticsearch.MlDataframeAnalysisOutlierDetection?
        public var regression: Elastic.Elasticsearch.MlDataframeAnalysisRegression?

        public init(
            classification: Elastic.Elasticsearch.MlDataframeAnalysisClassification? = nil,
            outlierDetection: Elastic.Elasticsearch.MlDataframeAnalysisOutlierDetection? = nil,
            regression: Elastic.Elasticsearch.MlDataframeAnalysisRegression? = nil
        ) {
            self.classification = classification
            self.outlierDetection = outlierDetection
            self.regression = regression
        }
    }
}
