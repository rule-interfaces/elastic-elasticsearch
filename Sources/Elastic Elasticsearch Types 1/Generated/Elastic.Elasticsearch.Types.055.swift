import Coder_Macros
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetGetResult: Hashable, Sendable, JSON.Coded {
        @Named("_index")
        public var index: String
        public var found: Bool
        @Named("_id")
        public var id: String
        public var fields: [String: JSON]?
        @Named("_ignored")
        public var ignored: [String]?
        @Named("_primary_term")
        public var primaryTerm: Int64?
        @Named("_routing")
        public var routing: String?
        @Named("_seq_no")
        public var seqNo: Int64?
        @Named("_source")
        public var source: JSON?
        @Named("_version")
        public var version: Int64?

        public init(
            index: String,
            found: Bool,
            id: String,
            fields: [String: JSON]? = nil,
            ignored: [String]? = nil,
            primaryTerm: Int64? = nil,
            routing: String? = nil,
            seqNo: Int64? = nil,
            source: JSON? = nil,
            version: Int64? = nil
        ) {
            self.index = index
            self.found = found
            self.id = id
            self.fields = fields
            self.ignored = ignored
            self.primaryTerm = primaryTerm
            self.routing = routing
            self.seqNo = seqNo
            self.source = source
            self.version = version
        }
    }
}
