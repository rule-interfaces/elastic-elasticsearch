public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceDocumentExtractionDocumentExtractionTaskSettings: Hashable, Sendable, JSON.Coded {
        public var outputFormat: String?
        public var parameters: [String: JSON]?

        public init(outputFormat: String? = nil, parameters: [String: JSON]? = nil) {
            self.outputFormat = outputFormat
            self.parameters = parameters
        }
    }
}
