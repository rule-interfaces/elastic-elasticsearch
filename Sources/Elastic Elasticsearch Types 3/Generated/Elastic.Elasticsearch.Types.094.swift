public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnnEvalKnnEvalReportedSettings: Hashable, Sendable, JSON.Coded {
        public var visitPercentage: Double?
        public var numCandidates: Int64?
        public var rescoreVector: Elastic.Elasticsearch.RescoreVector?
        public var exact: Bool?
        public var rescoreWindowCapped: Bool?
        public var quantizedScores: Bool?

        public init(
            visitPercentage: Double? = nil,
            numCandidates: Int64? = nil,
            rescoreVector: Elastic.Elasticsearch.RescoreVector? = nil,
            exact: Bool? = nil,
            rescoreWindowCapped: Bool? = nil,
            quantizedScores: Bool? = nil
        ) {
            self.visitPercentage = visitPercentage
            self.numCandidates = numCandidates
            self.rescoreVector = rescoreVector
            self.exact = exact
            self.rescoreWindowCapped = rescoreWindowCapped
            self.quantizedScores = quantizedScores
        }
    }
}
