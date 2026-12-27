public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceAmazonSageMakerTaskSettings: Hashable, Sendable, JSON.Coded {
        public var customAttributes: String?
        public var enableExplanations: String?
        public var inferenceId: String?
        public var sessionId: String?
        public var targetVariant: String?

        public init(customAttributes: String? = nil, enableExplanations: String? = nil, inferenceId: String? = nil, sessionId: String? = nil, targetVariant: String? = nil) {
            self.customAttributes = customAttributes
            self.enableExplanations = enableExplanations
            self.inferenceId = inferenceId
            self.sessionId = sessionId
            self.targetVariant = targetVariant
        }
    }
}
