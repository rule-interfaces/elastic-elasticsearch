public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherEmail: Hashable, Sendable, JSON.Coded {
        public var subject: String
        public var to: Elastic.Elasticsearch.WatcherEmail.To
        public var id: String?
        public var bcc: Elastic.Elasticsearch.WatcherEmail.Bcc?
        public var body: Elastic.Elasticsearch.WatcherEmailBody?
        public var cc: Elastic.Elasticsearch.WatcherEmail.Cc?
        public var from: String?
        public var priority: Elastic.Elasticsearch.WatcherEmail.Priority?
        public var replyTo: Elastic.Elasticsearch.WatcherEmail.ReplyTo?
        public var sentDate: Elastic.Elasticsearch.DateTime?
        public var attachments: [String: Elastic.Elasticsearch.WatcherEmailAttachmentContainer]?

        public init(
            subject: String,
            to: Elastic.Elasticsearch.WatcherEmail.To,
            id: String? = nil,
            bcc: Elastic.Elasticsearch.WatcherEmail.Bcc? = nil,
            body: Elastic.Elasticsearch.WatcherEmailBody? = nil,
            cc: Elastic.Elasticsearch.WatcherEmail.Cc? = nil,
            from: String? = nil,
            priority: Elastic.Elasticsearch.WatcherEmail.Priority? = nil,
            replyTo: Elastic.Elasticsearch.WatcherEmail.ReplyTo? = nil,
            sentDate: Elastic.Elasticsearch.DateTime? = nil,
            attachments: [String: Elastic.Elasticsearch.WatcherEmailAttachmentContainer]? = nil
        ) {
            self.subject = subject
            self.to = to
            self.id = id
            self.bcc = bcc
            self.body = body
            self.cc = cc
            self.from = from
            self.priority = priority
            self.replyTo = replyTo
            self.sentDate = sentDate
            self.attachments = attachments
        }
    }
}

extension Elastic.Elasticsearch.WatcherEmail.Bcc {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.WatcherEmail.Cc {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.WatcherEmail.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "lowest": .lowest
            case "low": .low
            case "normal": .normal
            case "high": .high
            case "highest": .highest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lowest: "lowest"
        case .low: "low"
        case .normal: "normal"
        case .high: "high"
        case .highest: "highest"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.WatcherEmail.ReplyTo {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.WatcherEmail.To {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.WatcherEmail {
    public enum Bcc: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.WatcherEmail {
    public enum Cc: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.WatcherEmail {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lowest
        case low
        case normal
        case high
        case highest
        case other(String)
    }
}

extension Elastic.Elasticsearch.WatcherEmail {
    public enum ReplyTo: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.WatcherEmail {
    public enum To: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
