public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6
public import JSON

extension Elastic.Elasticsearch.Path.Application.SearchApplication {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.Application.SearchApplication {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.Application.SearchApplication.Item { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.Application.SearchApplication.Item {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SearchApplicationSearchApplication {
        try await self.contract.application.searchApplication.get(name: self.name)
    }

    public func replace(
        indices: [String],
        create: Bool? = nil,
        analyticsCollectionName: String? = nil,
        template: Elastic.Elasticsearch.SearchApplicationSearchApplicationTemplate? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Application.SearchApplication.Reply.Replace {
        try await self.contract.application.searchApplication.replace(
            name: self.name,
            ElasticElasticsearchContracts6.Application.SearchApplication.Request.ReplaceQuery(create: create),
            ElasticElasticsearchContracts6.Application.SearchApplication.Request.Replace(indices: indices, analyticsCollectionName: analyticsCollectionName, template: template)
        )
    }

    public func delete() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.application.searchApplication.delete(name: self.name)
    }

    public func renderQuery(params: [String: JSON]? = nil) async throws(Elastic.Elasticsearch.Failure) -> JSON {
        try await self.contract.application.searchApplication.renderQuery(name: self.name, ElasticElasticsearchContracts6.Application.SearchApplication.Request.RenderQuery(params: params))
    }
}
