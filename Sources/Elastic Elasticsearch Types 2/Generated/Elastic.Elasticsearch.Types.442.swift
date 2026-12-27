public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherSlackAttachmentField: Hashable, Sendable, JSON.Coded {
        public var short: Bool
        public var title: String
        public var value: String

        public init(short: Bool, title: String, value: String) {
            self.short = short
            self.title = title
            self.value = value
        }
    }
}
