public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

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
        _ query: ElasticElasticsearchContracts6.RankEval.RequestValues.GetIndexQuery,
        _ request: ElasticElasticsearchContracts6.RankEval.RequestValues.GetIndex
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.RankEval.Reply.GetIndex {
        try await self.contract.rankEval.get(index: self.index, query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts6.RankEval.RequestValues.CallAsFunctionIndexQuery,
        _ request: ElasticElasticsearchContracts6.RankEval.RequestValues.CallAsFunctionIndex
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.RankEval.Reply.CallAsFunctionIndex {
        try await self.contract.rankEval(index: self.index, query, request)
    }
}
