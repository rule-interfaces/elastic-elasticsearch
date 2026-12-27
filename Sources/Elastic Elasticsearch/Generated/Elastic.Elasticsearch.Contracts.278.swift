public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Item.Ilm {
    public struct Explain: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Ilm {
    public var explain: Elastic.Elasticsearch.Path.Item.Ilm.Explain { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Ilm.Explain {
    public func get(
        onlyErrors: Bool? = nil,
        onlyManaged: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        masterTimeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Ilm.Explain.Reply.Get {
        try await self.contract.ilm.explain.get(
            index: self.index,
            ElasticElasticsearchContracts2.Ilm.Explain.Request.GetQuery(onlyErrors: onlyErrors, onlyManaged: onlyManaged, expandWildcards: expandWildcards, masterTimeout: masterTimeout)
        )
    }
}
