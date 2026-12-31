public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceCompletionToolFunction: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var parameters: JSON?
        public var strict: Bool?

        public init(name: String, description: String? = nil, parameters: JSON? = nil, strict: Bool? = nil) {
            self.name = name
            self.description = description
            self.parameters = parameters
            self.strict = strict
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceCompletionResult: Hashable, Sendable, JSON.Coded {
        public var result: String

        public init(result: String) {
            self.result = result
        }
    }
}
