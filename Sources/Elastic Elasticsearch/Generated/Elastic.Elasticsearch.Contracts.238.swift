public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.SnapshotStep {
    public struct Clone: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let repository: String
        package let snapshot: String
    }
}

extension Elastic.Elasticsearch.Path.SnapshotStep {
    public var clone: Elastic.Elasticsearch.Path.SnapshotStep.Clone { .init(contract: contract, repository: repository, snapshot: snapshot) }
}
