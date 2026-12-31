public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherChainInput: Hashable, Sendable, JSON.Coded {
        public var inputs: [[String: Elastic.Elasticsearch.WatcherInputContainer]]

        public init(inputs: [[String: Elastic.Elasticsearch.WatcherInputContainer]]) {
            self.inputs = inputs
        }
    }
}
