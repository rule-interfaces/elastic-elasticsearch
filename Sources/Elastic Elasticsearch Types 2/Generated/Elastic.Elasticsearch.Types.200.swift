public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextStructureTopHit: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var value: JSON

        public init(count: Int64, value: JSON) {
            self.count = count
            self.value = value
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextStructureTestGrokPatternMatchedField: Hashable, Sendable, JSON.Coded {
        public var match: String
        public var offset: Int64
        public var length: Int64

        public init(match: String, offset: Int64, length: Int64) {
            self.match = match
            self.offset = offset
            self.length = length
        }
    }
}
