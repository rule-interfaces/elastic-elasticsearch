public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlmPolicy: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var repository: String
        public var schedule: String
        public var config: Elastic.Elasticsearch.SlmConfiguration?
        public var retention: Elastic.Elasticsearch.SlmRetention?

        public init(name: String, repository: String, schedule: String, config: Elastic.Elasticsearch.SlmConfiguration? = nil, retention: Elastic.Elasticsearch.SlmRetention? = nil) {
            self.name = name
            self.repository = repository
            self.schedule = schedule
            self.config = config
            self.retention = retention
        }
    }
}
