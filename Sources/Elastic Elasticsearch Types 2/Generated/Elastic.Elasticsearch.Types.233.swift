public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslIntervalsRange: Hashable, Sendable, JSON.Coded {
        public var analyzer: String?
        public var gte: String?
        public var gt: String?
        public var lte: String?
        public var lt: String?
        public var useField: String?

        public init(analyzer: String? = nil, gte: String? = nil, gt: String? = nil, lte: String? = nil, lt: String? = nil, useField: String? = nil) {
            self.analyzer = analyzer
            self.gte = gte
            self.gt = gt
            self.lte = lte
            self.lt = lt
            self.useField = useField
        }
    }
}
