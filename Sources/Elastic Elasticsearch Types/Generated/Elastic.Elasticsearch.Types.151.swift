public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherExecutionResult: Hashable, Sendable, JSON.Coded {
        public var actions: [Elastic.Elasticsearch.WatcherExecutionResultAction]
        public var executionDuration: Int64
        public var executionTime: Elastic.Elasticsearch.DateTime
        public var condition: Elastic.Elasticsearch.WatcherExecutionResultCondition?
        public var input: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.WatcherExecutionResultInput>?
        public var transform: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.WatcherExecutionResultTransform>?

        public init(
            actions: [Elastic.Elasticsearch.WatcherExecutionResultAction],
            executionDuration: Int64,
            executionTime: Elastic.Elasticsearch.DateTime,
            condition: Elastic.Elasticsearch.WatcherExecutionResultCondition? = nil,
            input: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.WatcherExecutionResultInput>? = nil,
            transform: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.WatcherExecutionResultTransform>? = nil
        ) {
            self.actions = actions
            self.executionDuration = executionDuration
            self.executionTime = executionTime
            self.condition = condition
            self.input = input
            self.transform = transform
        }
    }
}
