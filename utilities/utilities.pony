use "files"
use pst = "collections/persistent"
use mut = "collections"

class val Result
    let year: U32
    let day: U32
    let part: U32
    let result: String

    new create(year': U32, day': U32, part': U32, result': String) =>
        year = year'
        day = day'
        part = part'
        result = result'

primitive Storage
    fun slurp(env: Env, filename: String): String? =>
        let path = FilePath(FileAuth(env.root), filename)
        var content = ""
        match OpenFile(path)
        | let file: File =>
            while file.errno() is FileOK do
                content = content.add(file.read_string(1024))
            end
        else
            error
        end
        content

    fun getlines(env: Env, filename: String): Array[String]? =>
        let path = FilePath(FileAuth(env.root), filename)
        let lines = Array[String](0)
        match OpenFile(path)
        | let file: File =>
            let file_lines = FileLines(file)
            try
                while file_lines.has_next() do
                    lines.push(file_lines.next()?)
                end
            end
        else
            error
        end
        lines

type Frequency[K: (mut.Hashable val & Equatable[K] val), V: Any #share] is pst.Map[K, V]

class val FrequencyEntry[K: Any #read, V: Comparable[V] #read] is Comparable[FrequencyEntry[K, V]]
    let key: K
    let value: V

    new create(key': K, value': V) =>
        key = key'
        value = value'

    fun lt(other: FrequencyEntry[K, V]): Bool =>
        value < other.value
