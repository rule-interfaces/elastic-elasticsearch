public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Analyze: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var analyze: Elastic.Elasticsearch.Path.Analyze { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Analyze {
    public func get(
        _ query: ElasticElasticsearchContracts3.Analyze.RequestValues.GetQuery2,
        _ request: ElasticElasticsearchContracts3.Analyze.RequestValues.GetQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Analyze.Reply.GetQuery {
        try await self.contract.analyze.get(query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts3.Analyze.RequestValues.CallAsFunctionQuery2,
        _ request: ElasticElasticsearchContracts3.Analyze.RequestValues.CallAsFunctionQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Analyze.Reply.CallAsFunctionQuery {
        try await self.contract.analyze(query, request)
    }
}
