public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5

extension Elastic.Elasticsearch.Path.Watcher.Query {
    public struct Watches: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Watcher.Query {
    public var watches: Elastic.Elasticsearch.Path.Watcher.Query.Watches { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Watcher.Query.Watches {
    public func get(
        from: Int64? = nil,
        size: Int64? = nil,
        query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
        sort: Elastic.Elasticsearch.Sort? = nil,
        searchAfter: [Elastic.Elasticsearch.FieldValue]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Query.Watches.Reply.Get {
        try await self.contract.watcher.query.watches.get(ElasticElasticsearchContracts8.Watcher.Query.Watches.Request.Get(from: from, size: size, query: query, sort: sort, searchAfter: searchAfter))
    }

    public func create(
        from: Int64? = nil,
        size: Int64? = nil,
        query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
        sort: Elastic.Elasticsearch.Sort? = nil,
        searchAfter: [Elastic.Elasticsearch.FieldValue]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Query.Watches.Reply.Create {
        try await self.contract.watcher.query.watches.create(
            ElasticElasticsearchContracts8.Watcher.Query.Watches.Request.Create(from: from, size: size, query: query, sort: sort, searchAfter: searchAfter)
        )
    }
}
