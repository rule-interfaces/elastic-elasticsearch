public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path {
    public struct Watcher: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var watcher: Elastic.Elasticsearch.Path.Watcher { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Watcher {
    public struct Watch: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Watcher {
    public var watch: Elastic.Elasticsearch.Path.Watcher.Watch { .init(contract: contract) }
}
