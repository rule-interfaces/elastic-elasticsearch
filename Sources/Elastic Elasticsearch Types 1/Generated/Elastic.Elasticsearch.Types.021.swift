public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatMasterMasterRecord: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var host: String?
        public var ip: String?
        public var node: String?

        public init(id: String? = nil, host: String? = nil, ip: String? = nil, node: String? = nil) {
            self.id = id
            self.host = host
            self.ip = ip
            self.node = node
        }
    }
}
