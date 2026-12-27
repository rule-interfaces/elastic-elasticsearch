public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security.Enroll {
    public struct Kibana: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.Enroll {
    public var kibana: Elastic.Elasticsearch.Path.Security.Enroll.Kibana { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.Enroll.Kibana {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Enroll.Kibana.Reply.Get { try await self.contract.security.enroll.kibana.get() }
}
