public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchSmoothingModelContainer: Hashable, Sendable, JSON.Coded {
        public var laplace: Elastic.Elasticsearch.SearchLaplaceSmoothingModel?
        public var linearInterpolation: Elastic.Elasticsearch.SearchLinearInterpolationSmoothingModel?
        public var stupidBackoff: Elastic.Elasticsearch.SearchStupidBackoffSmoothingModel?

        public init(
            laplace: Elastic.Elasticsearch.SearchLaplaceSmoothingModel? = nil,
            linearInterpolation: Elastic.Elasticsearch.SearchLinearInterpolationSmoothingModel? = nil,
            stupidBackoff: Elastic.Elasticsearch.SearchStupidBackoffSmoothingModel? = nil
        ) {
            self.laplace = laplace
            self.linearInterpolation = linearInterpolation
            self.stupidBackoff = stupidBackoff
        }
    }
}
