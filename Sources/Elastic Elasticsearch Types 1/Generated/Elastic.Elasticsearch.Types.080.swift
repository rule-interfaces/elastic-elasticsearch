public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceDeleteInferenceEndpointResult: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool
        public var pipelines: [String]

        public init(acknowledged: Bool, pipelines: [String]) {
            self.acknowledged = acknowledged
            self.pipelines = pipelines
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceAlibabaCloudTaskSettings: Hashable, Sendable, JSON.Coded {
        public var inputType: String?
        public var returnToken: Bool?

        public init(inputType: String? = nil, returnToken: Bool? = nil) {
            self.inputType = inputType
            self.returnToken = returnToken
        }
    }
}
