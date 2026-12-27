public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestInferenceConfigClassification: Hashable, Sendable, JSON.Coded {
        public var numTopClasses: Int64?
        public var numTopFeatureImportanceValues: Int64?
        public var resultsField: String?
        public var topClassesResultsField: String?
        public var predictionFieldType: String?

        public init(numTopClasses: Int64? = nil, numTopFeatureImportanceValues: Int64? = nil, resultsField: String? = nil, topClassesResultsField: String? = nil, predictionFieldType: String? = nil) {
            self.numTopClasses = numTopClasses
            self.numTopFeatureImportanceValues = numTopFeatureImportanceValues
            self.resultsField = resultsField
            self.topClassesResultsField = topClassesResultsField
            self.predictionFieldType = predictionFieldType
        }
    }
}
