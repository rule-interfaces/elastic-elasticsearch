public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Security.Query {
    public struct User: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.Query {
    public var user: Elastic.Elasticsearch.Path.Security.Query.User { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.Query.User {
    public func get(
        withProfileUid: Bool? = nil,
        query: Elastic.Elasticsearch.SecurityQueryUserUserQueryContainer? = nil,
        from: Int64? = nil,
        sort: Elastic.Elasticsearch.Sort? = nil,
        size: Int64? = nil,
        searchAfter: [Elastic.Elasticsearch.FieldValue]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Query.User.Reply.Get {
        try await self.contract.security.query.user.get(
            ElasticElasticsearchContracts7.Security.Query.User.Request.GetQuery(withProfileUid: withProfileUid),
            ElasticElasticsearchContracts7.Security.Query.User.Request.Get(query: query, from: from, sort: sort, size: size, searchAfter: searchAfter)
        )
    }

    public func create(
        withProfileUid: Bool? = nil,
        query: Elastic.Elasticsearch.SecurityQueryUserUserQueryContainer? = nil,
        from: Int64? = nil,
        sort: Elastic.Elasticsearch.Sort? = nil,
        size: Int64? = nil,
        searchAfter: [Elastic.Elasticsearch.FieldValue]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Query.User.Reply.Create {
        try await self.contract.security.query.user.create(
            ElasticElasticsearchContracts7.Security.Query.User.Request.CreateQuery(withProfileUid: withProfileUid),
            ElasticElasticsearchContracts7.Security.Query.User.Request.Create(query: query, from: from, sort: sort, size: size, searchAfter: searchAfter)
        )
    }
}
