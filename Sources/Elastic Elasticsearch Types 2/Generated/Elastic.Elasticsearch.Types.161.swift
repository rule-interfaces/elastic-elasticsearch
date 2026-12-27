public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlTrainedModelConfigInput: Hashable, Sendable, JSON.Coded {
        public var fieldNames: [String]

        public init(fieldNames: [String]) {
            self.fieldNames = fieldNames
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlRegressionInferenceOptions: Hashable, Sendable, JSON.Coded {
        public var resultsField: String?
        public var numTopFeatureImportanceValues: Int64?

        public init(resultsField: String? = nil, numTopFeatureImportanceValues: Int64? = nil) {
            self.resultsField = resultsField
            self.numTopFeatureImportanceValues = numTopFeatureImportanceValues
        }
    }
}
