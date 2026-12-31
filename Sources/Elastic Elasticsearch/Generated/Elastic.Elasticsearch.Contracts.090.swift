public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Security.Query {
    public struct ApiKey: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.Query {
    public var apiKey: Elastic.Elasticsearch.Path.Security.Query.ApiKey { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.Query.ApiKey {
    public func get(
        withLimitedBy: Bool? = nil,
        withProfileUid: Bool? = nil,
        typedKeys: Bool? = nil,
        aggregations: [String: Elastic.Elasticsearch.SecurityQueryApiKeysApiKeyAggregationContainer]? = nil,
        query: Elastic.Elasticsearch.SecurityQueryApiKeysApiKeyQueryContainer? = nil,
        from: Int64? = nil,
        sort: Elastic.Elasticsearch.Sort? = nil,
        size: Int64? = nil,
        searchAfter: [Elastic.Elasticsearch.FieldValue]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Query.ApiKey.Reply.Get {
        try await self.contract.security.query.apiKey.get(
            ElasticElasticsearchContracts7.Security.Query.ApiKey.Request.GetQuery(withLimitedBy: withLimitedBy, withProfileUid: withProfileUid, typedKeys: typedKeys),
            ElasticElasticsearchContracts7.Security.Query.ApiKey.Request.Get(aggregations: aggregations, query: query, from: from, sort: sort, size: size, searchAfter: searchAfter)
        )
    }

    public func create(
        withLimitedBy: Bool? = nil,
        withProfileUid: Bool? = nil,
        typedKeys: Bool? = nil,
        aggregations: [String: Elastic.Elasticsearch.SecurityQueryApiKeysApiKeyAggregationContainer]? = nil,
        query: Elastic.Elasticsearch.SecurityQueryApiKeysApiKeyQueryContainer? = nil,
        from: Int64? = nil,
        sort: Elastic.Elasticsearch.Sort? = nil,
        size: Int64? = nil,
        searchAfter: [Elastic.Elasticsearch.FieldValue]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Query.ApiKey.Reply.Create {
        try await self.contract.security.query.apiKey.create(
            ElasticElasticsearchContracts7.Security.Query.ApiKey.Request.CreateQuery(withLimitedBy: withLimitedBy, withProfileUid: withProfileUid, typedKeys: typedKeys),
            ElasticElasticsearchContracts7.Security.Query.ApiKey.Request.Create(aggregations: aggregations, query: query, from: from, sort: sort, size: size, searchAfter: searchAfter)
        )
    }
}
