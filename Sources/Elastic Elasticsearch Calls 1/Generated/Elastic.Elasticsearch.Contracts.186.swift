public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch.Path.Resolve.Index {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.Resolve.Index {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.Resolve.Index.Item { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.Resolve.Index.Item {
    public func get(
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        allowNoIndices: Bool? = nil,
        mode: ElasticElasticsearchContracts3.Resolve.Index.Request.GetQuery.Mode? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Resolve.Index.Reply.Get {
        try await self.contract.resolve.index.get(
            name: self.name,
            ElasticElasticsearchContracts3.Resolve.Index.Request.GetQuery(expandWildcards: expandWildcards, ignoreUnavailable: ignoreUnavailable, allowNoIndices: allowNoIndices, mode: mode)
        )
    }

    public func update(
        _ query: ElasticElasticsearchContracts3.Resolve.Index.Request.UpdateQuery,
        _ request: JSON
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Resolve.Index.Reply.Update {
        try await self.contract.resolve.index.update(name: self.name, query, request)
    }
}
