public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterRerouteRerouteExplanation: Hashable, Sendable, JSON.Coded {
        public var command: String
        public var decisions: [Elastic.Elasticsearch.ClusterRerouteRerouteDecision]
        public var parameters: Elastic.Elasticsearch.ClusterRerouteRerouteParameters

        public init(command: String, decisions: [Elastic.Elasticsearch.ClusterRerouteRerouteDecision], parameters: Elastic.Elasticsearch.ClusterRerouteRerouteParameters) {
            self.command = command
            self.decisions = decisions
            self.parameters = parameters
        }
    }
}
