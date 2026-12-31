public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageEqlFeaturesKeys: Hashable, Sendable, JSON.Coded {
        public var joinKeysTwo: Int64
        public var joinKeysOne: Int64
        public var joinKeysThree: Int64
        public var joinKeysFiveOrMore: Int64
        public var joinKeysFour: Int64

        public init(joinKeysTwo: Int64, joinKeysOne: Int64, joinKeysThree: Int64, joinKeysFiveOrMore: Int64, joinKeysFour: Int64) {
            self.joinKeysTwo = joinKeysTwo
            self.joinKeysOne = joinKeysOne
            self.joinKeysThree = joinKeysThree
            self.joinKeysFiveOrMore = joinKeysFiveOrMore
            self.joinKeysFour = joinKeysFour
        }
    }
}
