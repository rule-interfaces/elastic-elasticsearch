public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_5
public import JSON

extension Elastic.Elasticsearch.Path.Render.Template {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Render.Template {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Render.Template.Item { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Render.Template.Item {
    public func get(
        id: String? = nil,
        file: String? = nil,
        params: [String: JSON]? = nil,
        source: Elastic.Elasticsearch.ScriptSource? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Render.Template.Reply.GetId {
        try await self.contract.render.template.get(id: self.id, ElasticElasticsearchContracts6.Render.Template.RequestValues.GetId(id: id, file: file, params: params, source: source))
    }

    public func callAsFunction(
        id: String? = nil,
        file: String? = nil,
        params: [String: JSON]? = nil,
        source: Elastic.Elasticsearch.ScriptSource? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Render.Template.Reply.CallAsFunctionId {
        try await self.contract.render.template(id: self.id, ElasticElasticsearchContracts6.Render.Template.RequestValues.CallAsFunctionId(id: id, file: file, params: params, source: source))
    }
}
