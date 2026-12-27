public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatNodeattrsNodeAttributesRecord: Hashable, Sendable, JSON.Coded {
        public var node: String?
        public var id: String?
        public var pid: String?
        public var host: String?
        public var ip: String?
        public var port: String?
        public var attr: String?
        public var value: String?

        public init(node: String? = nil, id: String? = nil, pid: String? = nil, host: String? = nil, ip: String? = nil, port: String? = nil, attr: String? = nil, value: String? = nil) {
            self.node = node
            self.id = id
            self.pid = pid
            self.host = host
            self.ip = ip
            self.port = port
            self.attr = attr
            self.value = value
        }
    }
}
