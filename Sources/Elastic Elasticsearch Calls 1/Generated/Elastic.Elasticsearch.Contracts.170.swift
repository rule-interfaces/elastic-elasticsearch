public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Template {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.Template {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.Template.Item { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.Template.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(flatSettings: Bool? = nil, local: Bool? = nil, masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesTemplateMapping] {
        try await self.contract.template.get(
            name: self.name,
            ElasticElasticsearchContracts3.Template.RequestValues.GetNameQuery(flatSettings: flatSettings, local: local, masterTimeout: masterTimeout)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts3.Template.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts3.Template.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.template(name: self.name, query, request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func put(
        _ query: ElasticElasticsearchContracts3.Template.RequestValues.PutQuery,
        _ request: ElasticElasticsearchContracts3.Template.RequestValues.Put
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.template.put(name: self.name, query, request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.template.delete(name: self.name, ElasticElasticsearchContracts3.Template.RequestValues.DeleteQuery(masterTimeout: masterTimeout, timeout: timeout))
    }

    public func head(flatSettings: Bool? = nil, local: Bool? = nil, masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) {
        try await self.contract.template.head(name: self.name, ElasticElasticsearchContracts3.Template.RequestValues.HeadQuery(flatSettings: flatSettings, local: local, masterTimeout: masterTimeout))
    }
}
