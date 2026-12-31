public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Security.Query {
    public struct Role: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.Query {
    public var role: Elastic.Elasticsearch.Path.Security.Query.Role { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.Query.Role {
    public func get(
        query: Elastic.Elasticsearch.SecurityQueryRoleRoleQueryContainer? = nil,
        from: Int64? = nil,
        sort: Elastic.Elasticsearch.Sort? = nil,
        size: Int64? = nil,
        searchAfter: [Elastic.Elasticsearch.FieldValue]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Query.Role.Reply.Get {
        try await self.contract.security.query.role.get(ElasticElasticsearchContracts7.Security.Query.Role.Request.Get(query: query, from: from, sort: sort, size: size, searchAfter: searchAfter))
    }

    public func create(
        query: Elastic.Elasticsearch.SecurityQueryRoleRoleQueryContainer? = nil,
        from: Int64? = nil,
        sort: Elastic.Elasticsearch.Sort? = nil,
        size: Int64? = nil,
        searchAfter: [Elastic.Elasticsearch.FieldValue]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Query.Role.Reply.Create {
        try await self.contract.security.query.role.create(
            ElasticElasticsearchContracts7.Security.Query.Role.Request.Create(query: query, from: from, sort: sort, size: size, searchAfter: searchAfter)
        )
    }
}
