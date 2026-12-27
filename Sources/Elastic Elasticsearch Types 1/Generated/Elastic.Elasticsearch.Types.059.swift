public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EsqlESQLDataSource: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var settings: [String: JSON]
        public var description: String?

        public init(name: String, type: String, settings: [String: JSON], description: String? = nil) {
            self.name = name
            self.type = type
            self.settings = settings
            self.description = description
        }
    }
}
