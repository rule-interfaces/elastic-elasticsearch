public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceCustomTaskSettings: Hashable, Sendable, JSON.Coded {
        public var parameters: [String: Elastic.Elasticsearch.InferenceCustomTaskParameter]?

        public init(parameters: [String: Elastic.Elasticsearch.InferenceCustomTaskParameter]? = nil) {
            self.parameters = parameters
        }
    }
}
