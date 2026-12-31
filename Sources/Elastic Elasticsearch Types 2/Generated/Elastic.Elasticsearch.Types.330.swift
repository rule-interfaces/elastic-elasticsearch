public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageMlDataFrameAnalyticsJobsAnalysis: Hashable, Sendable, JSON.Coded {
        public var classification: Int64?
        public var outlierDetection: Int64?
        public var regression: Int64?

        public init(classification: Int64? = nil, outlierDetection: Int64? = nil, regression: Int64? = nil) {
            self.classification = classification
            self.outlierDetection = outlierDetection
            self.regression = regression
        }
    }
}
