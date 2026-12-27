public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestInputConfig: Hashable, Sendable, JSON.Coded {
        public var inputField: String
        public var outputField: String

        public init(inputField: String, outputField: String) {
            self.inputField = inputField
            self.outputField = outputField
        }
    }
}
