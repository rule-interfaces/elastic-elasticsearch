public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageEqlFeaturesSequences: Hashable, Sendable, JSON.Coded {
        public var sequenceQueriesThree: Int64
        public var sequenceQueriesFour: Int64
        public var sequenceQueriesTwo: Int64
        public var sequenceUntil: Int64
        public var sequenceQueriesFiveOrMore: Int64
        public var sequenceMaxspan: Int64

        public init(sequenceQueriesThree: Int64, sequenceQueriesFour: Int64, sequenceQueriesTwo: Int64, sequenceUntil: Int64, sequenceQueriesFiveOrMore: Int64, sequenceMaxspan: Int64) {
            self.sequenceQueriesThree = sequenceQueriesThree
            self.sequenceQueriesFour = sequenceQueriesFour
            self.sequenceQueriesTwo = sequenceQueriesTwo
            self.sequenceUntil = sequenceUntil
            self.sequenceQueriesFiveOrMore = sequenceQueriesFiveOrMore
            self.sequenceMaxspan = sequenceMaxspan
        }
    }
}
