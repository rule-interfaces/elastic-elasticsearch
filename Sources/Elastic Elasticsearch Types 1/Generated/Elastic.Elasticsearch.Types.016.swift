public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatFielddataFielddataRecord: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var host: String?
        public var ip: String?
        public var node: String?
        public var field: String?
        public var size: String?

        public init(id: String? = nil, host: String? = nil, ip: String? = nil, node: String? = nil, field: String? = nil, size: String? = nil) {
            self.id = id
            self.host = host
            self.ip = ip
            self.node = node
            self.field = field
            self.size = size
        }
    }
}
