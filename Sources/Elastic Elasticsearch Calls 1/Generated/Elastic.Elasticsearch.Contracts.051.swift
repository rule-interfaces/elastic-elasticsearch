public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Cat {
    public struct CircuitBreakerPatterns: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let circuitBreakerPatterns: String
    }
}

extension Elastic.Elasticsearch.Path.Cat {
    public func circuitBreakerPatterns(_ circuitBreakerPatterns: String) -> Elastic.Elasticsearch.Path.Cat.CircuitBreakerPatterns {
        .init(contract: contract, circuitBreakerPatterns: circuitBreakerPatterns)
    }
}

extension Elastic.Elasticsearch.Path.Cat.CircuitBreakerPatterns {
    public func list(
        h: Elastic.Elasticsearch.CatTypesCatCircuitBreakerColumnsForm? = nil,
        s: Elastic.Elasticsearch.NamesForm? = nil,
        local: Bool? = nil,
        masterTimeout: String? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.CircuitBreaker.Request.ListCircuitBreakerPatternsQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.CircuitBreaker.Request.ListCircuitBreakerPatternsQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatCircuitBreakerCircuitBreakerRecord] {
        try await self.contract.cat.circuitBreaker.list(
            circuitBreakerPatterns: self.circuitBreakerPatterns,
            ElasticElasticsearchContracts1.Cat.CircuitBreaker.Request.ListCircuitBreakerPatternsQuery(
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
