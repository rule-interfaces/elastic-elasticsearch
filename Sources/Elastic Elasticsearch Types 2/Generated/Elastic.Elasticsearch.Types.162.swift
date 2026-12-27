public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlClassificationInferenceOptions: Hashable, Sendable, JSON.Coded {
        public var numTopClasses: Int64?
        public var numTopFeatureImportanceValues: Int64?
        public var predictionFieldType: String?
        public var resultsField: String?
        public var topClassesResultsField: String?

        public init(numTopClasses: Int64? = nil, numTopFeatureImportanceValues: Int64? = nil, predictionFieldType: String? = nil, resultsField: String? = nil, topClassesResultsField: String? = nil) {
            self.numTopClasses = numTopClasses
            self.numTopFeatureImportanceValues = numTopFeatureImportanceValues
            self.predictionFieldType = predictionFieldType
            self.resultsField = resultsField
            self.topClassesResultsField = topClassesResultsField
        }
    }
}
