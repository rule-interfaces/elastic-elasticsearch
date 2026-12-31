public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch.Path.Query.DataSource {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.Query.DataSource {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.Query.DataSource.Item { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.Query.DataSource.Item {
    public func get(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Query.DataSource.Reply.GetName {
        try await self.contract.query.dataSource.get(name: self.name, ElasticElasticsearchContracts2.Query.DataSource.Request.GetNameQuery(masterTimeout: masterTimeout))
    }

    public func replace(
        type: String,
        masterTimeout: String? = nil,
        timeout: String? = nil,
        description: String? = nil,
        settings: [String: JSON]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.query.dataSource.replace(
            name: self.name,
            ElasticElasticsearchContracts2.Query.DataSource.Request.ReplaceQuery(masterTimeout: masterTimeout, timeout: timeout),
            ElasticElasticsearchContracts2.Query.DataSource.Request.Replace(type: type, description: description, settings: settings)
        )
    }

    public func delete(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.query.dataSource.delete(name: self.name, ElasticElasticsearchContracts2.Query.DataSource.Request.DeleteQuery(masterTimeout: masterTimeout, timeout: timeout))
    }
}
