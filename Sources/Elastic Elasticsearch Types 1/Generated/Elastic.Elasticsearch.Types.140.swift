public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EsqlIdPath: Hashable, Sendable, JSON.Coded {
        public var path: String

        public init(path: String) {
            self.path = path
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GraphSampleDiversity: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var maxDocsPerValue: Int64

        public init(field: String, maxDocsPerValue: Int64) {
            self.field = field
            self.maxDocsPerValue = maxDocsPerValue
        }
    }
}
