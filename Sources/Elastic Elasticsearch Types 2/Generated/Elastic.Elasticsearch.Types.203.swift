public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherLoggingAction: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var level: String?
        public var category: String?

        public init(text: String, level: String? = nil, category: String? = nil) {
            self.text = text
            self.level = level
            self.category = category
        }
    }
}
