import Coder_Macros
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatPendingTasksPendingTasksRecord: Hashable, Sendable, JSON.Coded {
        @Named("insertOrder")
        public var insertOrder: String?
        @Named("timeInQueue")
        public var timeInQueue: String?
        public var priority: String?
        public var source: String?

        public init(insertOrder: String? = nil, timeInQueue: String? = nil, priority: String? = nil, source: String? = nil) {
            self.insertOrder = insertOrder
            self.timeInQueue = timeInQueue
            self.priority = priority
            self.source = source
        }
    }
}
