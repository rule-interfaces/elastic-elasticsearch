public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageEqlFeaturesJoin: Hashable, Sendable, JSON.Coded {
        public var joinQueriesTwo: Int64
        public var joinQueriesThree: Int64
        public var joinUntil: Int64
        public var joinQueriesFiveOrMore: Int64
        public var joinQueriesFour: Int64

        public init(joinQueriesTwo: Int64, joinQueriesThree: Int64, joinUntil: Int64, joinQueriesFiveOrMore: Int64, joinQueriesFour: Int64) {
            self.joinQueriesTwo = joinQueriesTwo
            self.joinQueriesThree = joinQueriesThree
            self.joinUntil = joinUntil
            self.joinQueriesFiveOrMore = joinQueriesFiveOrMore
            self.joinQueriesFour = joinQueriesFour
        }
    }
}
