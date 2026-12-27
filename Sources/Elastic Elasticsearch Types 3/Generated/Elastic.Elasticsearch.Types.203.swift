public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestDatabaseConfigurationFull: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var web: JSON?
        public var local: Elastic.Elasticsearch.IngestLocal?
        public var maxmind: Elastic.Elasticsearch.IngestMaxmind?
        public var ipinfo: JSON?

        public init(name: String, web: JSON? = nil, local: Elastic.Elasticsearch.IngestLocal? = nil, maxmind: Elastic.Elasticsearch.IngestMaxmind? = nil, ipinfo: JSON? = nil) {
            self.name = name
            self.web = web
            self.local = local
            self.maxmind = maxmind
            self.ipinfo = ipinfo
        }
    }
}
