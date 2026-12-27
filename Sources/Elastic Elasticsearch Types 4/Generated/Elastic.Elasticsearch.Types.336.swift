public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotSnapshotShardsStatus: Hashable, Sendable, JSON.Coded {
        public var stage: Elastic.Elasticsearch.SnapshotSnapshotShardsStatus.Stage
        public var stats: Elastic.Elasticsearch.SnapshotShardsStatsSummary

        public init(stage: Elastic.Elasticsearch.SnapshotSnapshotShardsStatus.Stage, stats: Elastic.Elasticsearch.SnapshotShardsStatsSummary) {
            self.stage = stage
            self.stats = stats
        }
    }
}

extension Elastic.Elasticsearch.SnapshotSnapshotShardsStatus.Stage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DONE": .done
            case "FAILURE": .failure
            case "FINALIZE": .finalize
            case "INIT": .`init`
            case "STARTED": .started
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .done: "DONE"
        case .failure: "FAILURE"
        case .finalize: "FINALIZE"
        case .`init`: "INIT"
        case .started: "STARTED"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.SnapshotSnapshotShardsStatus {
    public enum Stage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case done
        case failure
        case finalize
        case `init`
        case started
        case other(String)
    }
}
