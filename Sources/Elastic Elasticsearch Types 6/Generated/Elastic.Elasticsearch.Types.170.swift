public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherExecutionResultSearchInput: Hashable, Sendable, JSON.Coded {
        public var request: Elastic.Elasticsearch.WatcherSearchInputRequestDefinition

        @inline(never)
        public init(request: Elastic.Elasticsearch.WatcherSearchInputRequestDefinition) {
            self.request = request
        }
    }
}
