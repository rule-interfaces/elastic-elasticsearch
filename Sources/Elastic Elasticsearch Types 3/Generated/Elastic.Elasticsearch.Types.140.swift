public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackInfoBuildInformation: Hashable, Sendable, JSON.Coded {
        public var date: Elastic.Elasticsearch.DateTime
        public var hash: String

        public init(date: Elastic.Elasticsearch.DateTime, hash: String) {
            self.date = date
            self.hash = hash
        }
    }
}
