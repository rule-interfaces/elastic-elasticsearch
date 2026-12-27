public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherHttpInputProxy: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var port: Int64

        public init(host: String, port: Int64) {
            self.host = host
            self.port = port
        }
    }
}
