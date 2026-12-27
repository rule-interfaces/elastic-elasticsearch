public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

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
        _ query: ElasticElasticsearchContracts6.RankEval.RequestValues.GetQuery2,
        _ request: ElasticElasticsearchContracts6.RankEval.RequestValues.GetQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.RankEval.Reply.GetQuery {
        try await self.contract.rankEval.get(query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts6.RankEval.RequestValues.CallAsFunctionQuery2,
        _ request: ElasticElasticsearchContracts6.RankEval.RequestValues.CallAsFunctionQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.RankEval.Reply.CallAsFunctionQuery {
        try await self.contract.rankEval(query, request)
    }
}
