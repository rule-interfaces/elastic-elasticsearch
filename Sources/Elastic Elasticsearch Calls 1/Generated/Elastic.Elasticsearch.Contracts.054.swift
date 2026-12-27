public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Cat {
    public struct ThreadPoolPatterns: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let threadPoolPatterns: String
    }
}

extension Elastic.Elasticsearch.Path.Cat {
    public func threadPoolPatterns(_ threadPoolPatterns: String) -> Elastic.Elasticsearch.Path.Cat.ThreadPoolPatterns { .init(contract: contract, threadPoolPatterns: threadPoolPatterns) }
}

extension Elastic.Elasticsearch.Path.Cat.ThreadPoolPatterns {
    public func list(
        h: Elastic.Elasticsearch.CatTypesCatThreadPoolColumnsForm? = nil,
        s: Elastic.Elasticsearch.NamesForm? = nil,
        local: Bool? = nil,
        masterTimeout: String? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.ThreadPool.Request.ListThreadPoolPatternsQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.ThreadPool.Request.ListThreadPoolPatternsQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatThreadPoolThreadPoolRecord] {
        try await self.contract.cat.threadPool.list(
            threadPoolPatterns: self.threadPoolPatterns,
            ElasticElasticsearchContracts1.Cat.ThreadPool.Request.ListThreadPoolPatternsQuery(
                h: h,
                s: s,
                local: local,
                masterTimeout: masterTimeout,
                format: format,
                help: help,
                v: v,
                bytes: bytes,
                time: time
            )
        )
    }
}
