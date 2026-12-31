public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Query.View {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.Query.View {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.Query.View.Item { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.Query.View.Item {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Query.View.Reply.GetName { try await self.contract.query.view.get(name: self.name) }

    public func replace(query: String, validate: Bool? = nil, description: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.query.view.replace(
            name: self.name,
            ElasticElasticsearchContracts2.Query.View.Request.ReplaceQuery(validate: validate),
            ElasticElasticsearchContracts2.Query.View.Request.Replace(query: query, description: description)
        )
    }

    public func delete() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase { try await self.contract.query.view.delete(name: self.name) }
}
