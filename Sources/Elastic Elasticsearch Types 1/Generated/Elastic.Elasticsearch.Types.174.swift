public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceCustomResponseParams: Hashable, Sendable, JSON.Coded {
        public var jsonParser: [String: String]

        public init(jsonParser: [String: String]) {
            self.jsonParser = jsonParser
        }
    }
}
