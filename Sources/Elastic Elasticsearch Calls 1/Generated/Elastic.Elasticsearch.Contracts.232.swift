public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path {
    public struct License: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var license: Elastic.Elasticsearch.Path.License { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.License {
    public func get(acceptEnterprise: Bool? = nil, local: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.License.Reply.Get {
        try await self.contract.license.get(ElasticElasticsearchContracts4.License.Request.GetQuery(acceptEnterprise: acceptEnterprise, local: local))
    }

    public func create(
        _ query: ElasticElasticsearchContracts4.License.Request.CreateQuery,
        _ request: ElasticElasticsearchContracts4.License.Request.Create
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.License.Reply.Create {
        try await self.contract.license.create(query, request)
    }

    public func replace(
        _ query: ElasticElasticsearchContracts4.License.Request.ReplaceQuery,
        _ request: ElasticElasticsearchContracts4.License.Request.Replace
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.License.Reply.Replace {
        try await self.contract.license.replace(query, request)
    }

    public func delete(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.license.delete(ElasticElasticsearchContracts4.License.Request.DeleteQuery(masterTimeout: masterTimeout, timeout: timeout))
    }
}
