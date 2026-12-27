import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestRedact: Hashable, Sendable, JSON.Coded {
        @Named("_is_redacted")
        public var isRedacted: Bool

        public init(isRedacted: Bool) {
            self.isRedacted = isRedacted
        }
    }
}
