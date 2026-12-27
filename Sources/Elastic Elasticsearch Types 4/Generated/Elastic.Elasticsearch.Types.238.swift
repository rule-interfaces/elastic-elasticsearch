public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageWatcherActions: Hashable, Sendable, JSON.Coded {
        public var actions: [String: Elastic.Elasticsearch.XpackUsageWatcherActionTotals]

        public init(actions: [String: Elastic.Elasticsearch.XpackUsageWatcherActionTotals]) {
            self.actions = actions
        }
    }
}
