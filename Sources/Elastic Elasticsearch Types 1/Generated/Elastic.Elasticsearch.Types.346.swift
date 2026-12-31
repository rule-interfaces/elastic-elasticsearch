public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceEndpointMetadataDisplay: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var modelCreator: String?

        public init(name: String? = nil, modelCreator: String? = nil) {
            self.name = name
            self.modelCreator = modelCreator
        }
    }
}
