public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.ItemStep {
    public struct NewIndex: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let alias: String
        package let newIndex: String
    }
}

extension Elastic.Elasticsearch.Path.ItemStep {
    public func newIndex(_ newIndex: String) -> Elastic.Elasticsearch.Path.ItemStep.NewIndex { .init(contract: contract, alias: alias, newIndex: newIndex) }
}

extension Elastic.Elasticsearch.Path.ItemStep.NewIndex {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts3.Rollover.RequestValues.CallAsFunctionAliasNewIndexQuery,
        _ request: ElasticElasticsearchContracts3.Rollover.RequestValues.CallAsFunctionAliasNewIndex
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Rollover.Reply.CallAsFunctionAliasNewIndex {
        try await self.contract.rollover(alias: self.alias, newIndex: self.newIndex, query, request)
    }
}
