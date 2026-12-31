public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path {
    public struct RankEval: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var rankEval: Elastic.Elasticsearch.Path.RankEval { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.RankEval {
    public func get(
        requests: [Elastic.Elasticsearch.RankEvalRankEvalRequestItem],
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        searchType: ElasticElasticsearchContracts6.RankEval.RequestValues.GetQuery2.SearchType? = nil,
        metric: Elastic.Elasticsearch.RankEvalRankEvalMetric? = nil,
        templates: [Elastic.Elasticsearch.RankEvalRankEvalTemplate]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.RankEval.Reply.GetQuery {
        try await self.contract.rankEval.get(
            ElasticElasticsearchContracts6.RankEval.RequestValues.GetQuery2(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreUnavailable: ignoreUnavailable,
                searchType: searchType
            ),
            ElasticElasticsearchContracts6.RankEval.RequestValues.GetQuery(requests: requests, metric: metric, templates: templates)
        )
    }

    public func callAsFunction(
        requests: [Elastic.Elasticsearch.RankEvalRankEvalRequestItem],
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        searchType: ElasticElasticsearchContracts6.RankEval.RequestValues.CallAsFunctionQuery2.SearchType? = nil,
        metric: Elastic.Elasticsearch.RankEvalRankEvalMetric? = nil,
        templates: [Elastic.Elasticsearch.RankEvalRankEvalTemplate]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.RankEval.Reply.CallAsFunctionQuery {
        try await self.contract.rankEval(
            ElasticElasticsearchContracts6.RankEval.RequestValues.CallAsFunctionQuery2(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreUnavailable: ignoreUnavailable,
                searchType: searchType
            ),
            ElasticElasticsearchContracts6.RankEval.RequestValues.CallAsFunctionQuery(requests: requests, metric: metric, templates: templates)
        )
    }
}
