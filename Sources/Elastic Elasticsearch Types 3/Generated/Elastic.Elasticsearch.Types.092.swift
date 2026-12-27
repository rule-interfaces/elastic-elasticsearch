public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestGeoIpStatsGeoIpNodeDatabases: Hashable, Sendable, JSON.Coded {
        public var databases: [Elastic.Elasticsearch.IngestGeoIpStatsGeoIpNodeDatabaseName]
        public var filesInTemp: [String]

        public init(databases: [Elastic.Elasticsearch.IngestGeoIpStatsGeoIpNodeDatabaseName], filesInTemp: [String]) {
            self.databases = databases
            self.filesInTemp = filesInTemp
        }
    }
}
