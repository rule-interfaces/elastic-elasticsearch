public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Cat {
    public struct CircuitBreaker: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cat {
    public var circuitBreaker: Elastic.Elasticsearch.Path.Cat.CircuitBreaker { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cat.CircuitBreaker {
    public func list(
        h: Elastic.Elasticsearch.CatTypesCatCircuitBreakerColumnsForm? = nil,
        s: Elastic.Elasticsearch.NamesForm? = nil,
        local: Bool? = nil,
        masterTimeout: String? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.CircuitBreaker.Request.ListQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.CircuitBreaker.Request.ListQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatCircuitBreakerCircuitBreakerRecord] {
        try await self.contract.cat.circuitBreaker.list(
            ElasticElasticsearchContracts1.Cat.CircuitBreaker.Request.ListQuery(h: h, s: s, local: local, masterTimeout: masterTimeout, format: format, help: help, v: v, bytes: bytes, time: time)
        )
    }
}
