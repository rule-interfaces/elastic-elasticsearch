public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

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
        _ query: ElasticElasticsearchContracts2.Query.DataSource.Request.ReplaceQuery,
        _ request: ElasticElasticsearchContracts2.Query.DataSource.Request.Replace
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.query.dataSource.replace(name: self.name, query, request)
    }

    public func delete(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.query.dataSource.delete(name: self.name, ElasticElasticsearchContracts2.Query.DataSource.Request.DeleteQuery(masterTimeout: masterTimeout, timeout: timeout))
    }
}
