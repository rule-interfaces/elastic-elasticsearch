public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlFilter: Hashable, Sendable, JSON.Coded {
        public var filterId: String
        public var items: [String]
        public var description: String?

        public init(filterId: String, items: [String], description: String? = nil) {
            self.filterId = filterId
            self.items = items
            self.description = description
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlInfoNativeCode: Hashable, Sendable, JSON.Coded {
        public var buildHash: String
        public var version: String

        public init(buildHash: String, version: String) {
            self.buildHash = buildHash
            self.version = version
        }
    }
}
