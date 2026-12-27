import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MtermvectorsTermVectorsResult: Hashable, Sendable, JSON.Coded {
        @Named("_index")
        public var index: String
        @Named("_id")
        public var id: String?
        @Named("_version")
        public var version: Int64?
        public var took: Int64?
        public var found: Bool?
        public var termVectors: [String: Elastic.Elasticsearch.TermvectorsTermVector]?
        public var error: Elastic.Elasticsearch.ErrorCause?

        public init(
            index: String,
            id: String? = nil,
            version: Int64? = nil,
            took: Int64? = nil,
            found: Bool? = nil,
            termVectors: [String: Elastic.Elasticsearch.TermvectorsTermVector]? = nil,
            error: Elastic.Elasticsearch.ErrorCause? = nil
        ) {
            self.index = index
            self.id = id
            self.version = version
            self.took = took
            self.found = found
            self.termVectors = termVectors
            self.error = error
        }
    }
}
