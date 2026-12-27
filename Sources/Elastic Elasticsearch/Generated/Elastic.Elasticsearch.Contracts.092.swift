public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security.Enroll {
    public struct Node: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.Enroll {
    public var node: Elastic.Elasticsearch.Path.Security.Enroll.Node { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.Enroll.Node {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Enroll.Node.Reply.Get { try await self.contract.security.enroll.node.get() }
}
