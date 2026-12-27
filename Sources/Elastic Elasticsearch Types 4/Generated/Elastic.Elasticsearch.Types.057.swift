public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestGetGeoipDatabaseDatabaseConfigurationMetadata: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var version: Int64
        public var modifiedDateMillis: Int64
        public var database: Elastic.Elasticsearch.IngestDatabaseConfiguration

        public init(id: String, version: Int64, modifiedDateMillis: Int64, database: Elastic.Elasticsearch.IngestDatabaseConfiguration) {
            self.id = id
            self.version = version
            self.modifiedDateMillis = modifiedDateMillis
            self.database = database
        }
    }
}
