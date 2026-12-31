import Coder_Macros
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EqlHitsEvent: Hashable, Sendable, JSON.Coded {
        @Named("_index")
        public var index: String
        @Named("_id")
        public var id: String
        @Named("_source")
        public var source: JSON
        public var missing: Bool?
        public var fields: [String: [JSON]]?

        public init(index: String, id: String, source: JSON, missing: Bool? = nil, fields: [String: [JSON]]? = nil) {
            self.index = index
            self.id = id
            self.source = source
            self.missing = missing
            self.fields = fields
        }
    }
}
