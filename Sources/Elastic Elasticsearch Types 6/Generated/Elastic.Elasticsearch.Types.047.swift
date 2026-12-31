public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RankEvalRankEvalRequestItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var ratings: [Elastic.Elasticsearch.RankEvalDocumentRating]
        public var request: Elastic.Elasticsearch.RankEvalRankEvalQuery?
        public var templateId: String?
        public var params: [String: JSON]?

        public init(
            id: String,
            ratings: [Elastic.Elasticsearch.RankEvalDocumentRating],
            request: Elastic.Elasticsearch.RankEvalRankEvalQuery? = nil,
            templateId: String? = nil,
            params: [String: JSON]? = nil
        ) {
            self.id = id
            self.ratings = ratings
            self.request = request
            self.templateId = templateId
            self.params = params
        }
    }
}
