public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchKnnQueryProfileBreakdown: Hashable, Sendable, JSON.Coded {
        public var advance: Int64
        public var advanceCount: Int64
        public var buildScorer: Int64
        public var buildScorerCount: Int64
        public var computeMaxScore: Int64
        public var computeMaxScoreCount: Int64
        public var countWeight: Int64
        public var countWeightCount: Int64
        public var createWeight: Int64
        public var createWeightCount: Int64
        public var intoBitSet: Int64
        public var intoBitSetCount: Int64
        public var match: Int64
        public var matchCount: Int64
        public var nextDoc: Int64
        public var nextDocCount: Int64
        public var score: Int64
        public var scoreCount: Int64
        public var setMinCompetitiveScore: Int64
        public var setMinCompetitiveScoreCount: Int64
        public var shallowAdvance: Int64
        public var shallowAdvanceCount: Int64

        public init(
            advance: Int64,
            advanceCount: Int64,
            buildScorer: Int64,
            buildScorerCount: Int64,
            computeMaxScore: Int64,
            computeMaxScoreCount: Int64,
            countWeight: Int64,
            countWeightCount: Int64,
            createWeight: Int64,
            createWeightCount: Int64,
            intoBitSet: Int64,
            intoBitSetCount: Int64,
            match: Int64,
            matchCount: Int64,
            nextDoc: Int64,
            nextDocCount: Int64,
            score: Int64,
            scoreCount: Int64,
            setMinCompetitiveScore: Int64,
            setMinCompetitiveScoreCount: Int64,
            shallowAdvance: Int64,
            shallowAdvanceCount: Int64
        ) {
            self.advance = advance
            self.advanceCount = advanceCount
            self.buildScorer = buildScorer
            self.buildScorerCount = buildScorerCount
            self.computeMaxScore = computeMaxScore
            self.computeMaxScoreCount = computeMaxScoreCount
            self.countWeight = countWeight
            self.countWeightCount = countWeightCount
            self.createWeight = createWeight
            self.createWeightCount = createWeightCount
            self.intoBitSet = intoBitSet
            self.intoBitSetCount = intoBitSetCount
            self.match = match
            self.matchCount = matchCount
            self.nextDoc = nextDoc
            self.nextDocCount = nextDocCount
            self.score = score
            self.scoreCount = scoreCount
            self.setMinCompetitiveScore = setMinCompetitiveScore
            self.setMinCompetitiveScoreCount = setMinCompetitiveScoreCount
            self.shallowAdvance = shallowAdvance
            self.shallowAdvanceCount = shallowAdvanceCount
        }
    }
}
