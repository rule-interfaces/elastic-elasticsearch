public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieverContainer: Hashable, Sendable, JSON.Coded {
        public var standard: Elastic.Elasticsearch.StandardRetriever?
        public var knn: Elastic.Elasticsearch.KnnRetriever?
        public var rrf: Elastic.Elasticsearch.RRFRetriever?
        public var textSimilarityReranker: Elastic.Elasticsearch.TextSimilarityReranker?
        public var rule: Elastic.Elasticsearch.RuleRetriever?
        public var rescorer: Elastic.Elasticsearch.RescorerRetriever?
        public var linear: Elastic.Elasticsearch.LinearRetriever?
        public var pinned: Elastic.Elasticsearch.PinnedRetriever?
        public var diversify: Elastic.Elasticsearch.DiversifyRetriever?

        @inline(never)
        public init(
            standard: Elastic.Elasticsearch.StandardRetriever? = nil,
            knn: Elastic.Elasticsearch.KnnRetriever? = nil,
            rrf: Elastic.Elasticsearch.RRFRetriever? = nil,
            textSimilarityReranker: Elastic.Elasticsearch.TextSimilarityReranker? = nil,
            rule: Elastic.Elasticsearch.RuleRetriever? = nil,
            rescorer: Elastic.Elasticsearch.RescorerRetriever? = nil,
            linear: Elastic.Elasticsearch.LinearRetriever? = nil,
            pinned: Elastic.Elasticsearch.PinnedRetriever? = nil,
            diversify: Elastic.Elasticsearch.DiversifyRetriever? = nil
        ) {
            self.standard = standard
            self.knn = knn
            self.rrf = rrf
            self.textSimilarityReranker = textSimilarityReranker
            self.rule = rule
            self.rescorer = rescorer
            self.linear = linear
            self.pinned = pinned
            self.diversify = diversify
        }
    }
}
