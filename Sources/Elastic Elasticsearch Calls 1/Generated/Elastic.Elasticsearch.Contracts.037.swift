public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Cat {
    public struct Recovery: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cat {
    public var recovery: Elastic.Elasticsearch.Path.Cat.Recovery { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cat.Recovery {
    public func list(
        activeOnly: Bool? = nil,
        detailed: Bool? = nil,
        index: Elastic.Elasticsearch.IndicesForm? = nil,
        h: Elastic.Elasticsearch.CatTypesCatRecoveryColumnsForm? = nil,
        s: Elastic.Elasticsearch.NamesForm? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Recovery.Request.ListQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Recovery.Request.ListQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatRecoveryRecoveryRecord] {
        try await self.contract.cat.recovery.list(
            ElasticElasticsearchContracts1.Cat.Recovery.Request.ListQuery(
                activeOnly: activeOnly,
                detailed: detailed,
                index: index,
                h: h,
                s: s,
                format: format,
                help: help,
                v: v,
                bytes: bytes,
                time: time
            )
        )
    }
}
