public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.ItemStep {
    public struct Rollover: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let alias: String
    }
}

extension Elastic.Elasticsearch.Path.ItemStep {
    public var rollover: Elastic.Elasticsearch.Path.ItemStep.Rollover { .init(contract: contract, alias: alias) }
}

extension Elastic.Elasticsearch.Path.ItemStep.Rollover {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts3.Rollover.RequestValues.CallAsFunctionAliasQuery2,
        _ request: ElasticElasticsearchContracts3.Rollover.RequestValues.CallAsFunctionAliasQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Rollover.Reply.CallAsFunctionAliasQuery {
        try await self.contract.rollover(alias: self.alias, query, request)
    }
}
