public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestDatabaseConfiguration: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var maxmind: Elastic.Elasticsearch.IngestMaxmind?
        public var ipinfo: JSON?

        public init(name: String, maxmind: Elastic.Elasticsearch.IngestMaxmind? = nil, ipinfo: JSON? = nil) {
            self.name = name
            self.maxmind = maxmind
            self.ipinfo = ipinfo
        }
    }
}
