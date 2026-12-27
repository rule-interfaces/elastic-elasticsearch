public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDatafeedRunningState: Hashable, Sendable, JSON.Coded {
        public var realTimeConfigured: Bool
        public var realTimeRunning: Bool
        public var searchInterval: Elastic.Elasticsearch.MlRunningStateSearchInterval?

        public init(realTimeConfigured: Bool, realTimeRunning: Bool, searchInterval: Elastic.Elasticsearch.MlRunningStateSearchInterval? = nil) {
            self.realTimeConfigured = realTimeConfigured
            self.realTimeRunning = realTimeRunning
            self.searchInterval = searchInterval
        }
    }
}
