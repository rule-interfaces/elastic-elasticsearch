public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatCountCountRecord: Hashable, Sendable, JSON.Coded {
        public var epoch: Elastic.Elasticsearch.StringifiedEpochTimeUnitSeconds?
        public var timestamp: String?
        public var count: String?

        public init(epoch: Elastic.Elasticsearch.StringifiedEpochTimeUnitSeconds? = nil, timestamp: String? = nil, count: String? = nil) {
            self.epoch = epoch
            self.timestamp = timestamp
            self.count = count
        }
    }
}
