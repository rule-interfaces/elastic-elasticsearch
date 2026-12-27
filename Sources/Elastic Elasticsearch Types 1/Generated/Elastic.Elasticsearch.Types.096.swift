import Coder_Macros
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestDocument: Hashable, Sendable, JSON.Coded {
        @Named("_source")
        public var source: JSON
        @Named("_id")
        public var id: String?
        @Named("_index")
        public var index: String?

        public init(source: JSON, id: String? = nil, index: String? = nil) {
            self.source = source
            self.id = id
            self.index = index
        }
    }
}
