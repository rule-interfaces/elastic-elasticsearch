public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestGetIpLocationDatabaseDatabaseConfigurationMetadata: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var version: Int64
        public var database: Elastic.Elasticsearch.IngestDatabaseConfigurationFull
        public var modifiedDateMillis: Int64?
        public var modifiedDate: Int64?

        public init(id: String, version: Int64, database: Elastic.Elasticsearch.IngestDatabaseConfigurationFull, modifiedDateMillis: Int64? = nil, modifiedDate: Int64? = nil) {
            self.id = id
            self.version = version
            self.database = database
            self.modifiedDateMillis = modifiedDateMillis
            self.modifiedDate = modifiedDate
        }
    }
}
