import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InlineGet: Hashable, Sendable, JSON.Coded {
        public var found: Bool
        public var fields: [String: JSON]?
        @Named("_seq_no")
        public var seqNo: Int64?
        @Named("_primary_term")
        public var primaryTerm: Int64?
        @Named("_routing")
        public var routing: String?
        @Named("_source")
        public var source: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(found: Bool, fields: [String: JSON]? = nil, seqNo: Int64? = nil, primaryTerm: Int64? = nil, routing: String? = nil, source: JSON? = nil, additional: [String: JSON] = [:]) {
            self.found = found
            self.fields = fields
            self.seqNo = seqNo
            self.primaryTerm = primaryTerm
            self.routing = routing
            self.source = source
            self.additional = additional
        }
    }
}
