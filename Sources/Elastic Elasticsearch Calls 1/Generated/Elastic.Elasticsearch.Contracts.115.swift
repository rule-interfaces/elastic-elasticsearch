public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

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
        _ query: ElasticElasticsearchContracts2.Query.Dataset.Request.ReplaceQuery,
        _ request: ElasticElasticsearchContracts2.Query.Dataset.Request.Replace
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.query.dataset.replace(name: self.name, query, request)
    }

    public func delete(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.query.dataset.delete(name: self.name, ElasticElasticsearchContracts2.Query.Dataset.Request.DeleteQuery(masterTimeout: masterTimeout, timeout: timeout))
    }
}
