public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_5
public import JSON

extension Elastic.Elasticsearch.Path.Render {
    public struct Template: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Render {
    public var template: Elastic.Elasticsearch.Path.Render.Template { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Render.Template {
    public func get(
        id: String? = nil,
        file: String? = nil,
        params: [String: JSON]? = nil,
        source: Elastic.Elasticsearch.ScriptSource? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Render.Template.Reply.GetRequest {
        try await self.contract.render.template.get(ElasticElasticsearchContracts6.Render.Template.RequestValues.GetRequest(id: id, file: file, params: params, source: source))
    }

    public func callAsFunction(
        id: String? = nil,
        file: String? = nil,
        params: [String: JSON]? = nil,
        source: Elastic.Elasticsearch.ScriptSource? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Render.Template.Reply.CallAsFunctionRequest {
        try await self.contract.render.template(ElasticElasticsearchContracts6.Render.Template.RequestValues.CallAsFunctionRequest(id: id, file: file, params: params, source: source))
    }
}
