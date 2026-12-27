public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Cat {
    public struct ThreadPool: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cat {
    public var threadPool: Elastic.Elasticsearch.Path.Cat.ThreadPool { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cat.ThreadPool {
    public func list(
        h: Elastic.Elasticsearch.CatTypesCatThreadPoolColumnsForm? = nil,
        s: Elastic.Elasticsearch.NamesForm? = nil,
        local: Bool? = nil,
        masterTimeout: String? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.ThreadPool.Request.ListQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.ThreadPool.Request.ListQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatThreadPoolThreadPoolRecord] {
        try await self.contract.cat.threadPool.list(
            ElasticElasticsearchContracts1.Cat.ThreadPool.Request.ListQuery(h: h, s: s, local: local, masterTimeout: masterTimeout, format: format, help: help, v: v, bytes: bytes, time: time)
        )
    }
}
