public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON

extension Elastic.Elasticsearch.Path.Query.Dataset {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.Query.Dataset {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.Query.Dataset.Item { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.Query.Dataset.Item {
    public func get(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Query.Dataset.Reply.GetName {
        try await self.contract.query.dataset.get(name: self.name, ElasticElasticsearchContracts2.Query.Dataset.Request.GetNameQuery(masterTimeout: masterTimeout))
    }

    public func replace(
        dataSource: String,
        resource: String,
        masterTimeout: String? = nil,
        timeout: String? = nil,
        description: String? = nil,
        mappings: Elastic.Elasticsearch.EsqlDatasetMapping? = nil,
        settings: [String: JSON]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.query.dataset.replace(
            name: self.name,
            ElasticElasticsearchContracts2.Query.Dataset.Request.ReplaceQuery(masterTimeout: masterTimeout, timeout: timeout),
            ElasticElasticsearchContracts2.Query.Dataset.Request.Replace(dataSource: dataSource, resource: resource, description: description, mappings: mappings, settings: settings)
        )
    }

    public func delete(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.query.dataset.delete(name: self.name, ElasticElasticsearchContracts2.Query.Dataset.Request.DeleteQuery(masterTimeout: masterTimeout, timeout: timeout))
    }
}
