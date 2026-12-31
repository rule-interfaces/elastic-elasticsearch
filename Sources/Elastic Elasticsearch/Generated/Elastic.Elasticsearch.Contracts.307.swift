public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Item {
    public struct RankEval: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var rankEval: Elastic.Elasticsearch.Path.Item.RankEval { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.RankEval {
    public func get(
        requests: [Elastic.Elasticsearch.RankEvalRankEvalRequestItem],
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        searchType: ElasticElasticsearchContracts6.RankEval.RequestValues.GetIndexQuery.SearchType? = nil,
        metric: Elastic.Elasticsearch.RankEvalRankEvalMetric? = nil,
        templates: [Elastic.Elasticsearch.RankEvalRankEvalTemplate]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.RankEval.Reply.GetIndex {
        try await self.contract.rankEval.get(
            index: self.index,
            ElasticElasticsearchContracts6.RankEval.RequestValues.GetIndexQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreUnavailable: ignoreUnavailable,
                searchType: searchType
            ),
            ElasticElasticsearchContracts6.RankEval.RequestValues.GetIndex(requests: requests, metric: metric, templates: templates)
        )
    }

    public func callAsFunction(
        requests: [Elastic.Elasticsearch.RankEvalRankEvalRequestItem],
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        searchType: ElasticElasticsearchContracts6.RankEval.RequestValues.CallAsFunctionIndexQuery.SearchType? = nil,
        metric: Elastic.Elasticsearch.RankEvalRankEvalMetric? = nil,
        templates: [Elastic.Elasticsearch.RankEvalRankEvalTemplate]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.RankEval.Reply.CallAsFunctionIndex {
        try await self.contract.rankEval(
            index: self.index,
            ElasticElasticsearchContracts6.RankEval.RequestValues.CallAsFunctionIndexQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreUnavailable: ignoreUnavailable,
                searchType: searchType
            ),
            ElasticElasticsearchContracts6.RankEval.RequestValues.CallAsFunctionIndex(requests: requests, metric: metric, templates: templates)
        )
    }
}
