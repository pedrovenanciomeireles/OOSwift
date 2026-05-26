import Foundation

enum NivelAluno: String {
    case iniciante = "Treinador Iniciante"
    case intermediario = "Treinador Intermediário"
    case avancado = "Mestre Pokémon"
}

enum CategoriaAula: String {
    case musculacao = "Treino de Pedra"
    case spinning = "Corrida do Rapidash"
    case yoga = "Meditação Psíquica"
    case funcional = "Treino Funcional Pokémon"
    case luta = "Batalha Pokémon"
}

protocol Manutencao {

    var nomeItem: String { get }
    var historicoManutencao: [String] { get }

    func realizarReparo(data: String) throws
    func verificarRegularidade() -> Bool
}

enum ErroManutencao: Error {
    case equipamentoDefeituoso
}

class EquipamentoPokemon: Manutencao {

    let nomeItem: String

    private(set) var historicoManutencao: [String] = []

    private(set) var funcionando: Bool

    init(nomeItem: String, funcionando: Bool) {

        self.nomeItem = nomeItem
        self.funcionando = funcionando
    }

    func realizarReparo(data: String) throws {

        if !funcionando {
            throw ErroManutencao.equipamentoDefeituoso
        }

        historicoManutencao.append(
            "Reparo realizado em \(data) | Regular: \(funcionando)"
        )
    }

    func verificarRegularidade() -> Bool {

        return funcionando
    }
}

class Pessoa {

    let nome: String
    let email: String

    init(nome: String, email: String) {

        self.nome = nome
        self.email = email
    }

    func getDescricao() -> String {

        return """
        Nome: \(nome)
        Email: \(email)
        """
    }
}

class Instrutor: Pessoa {

    let especialidade: CategoriaAula

    init(
        nome: String,
        email: String,
        especialidade: CategoriaAula
    ) {

        self.especialidade = especialidade

        super.init(nome: nome, email: email)
    }
}

class Plano {

    let nome: String

    init(nome: String) {

        self.nome = nome
    }
}

class Aluno: Pessoa {

    let matricula: String

    var nivel: NivelAluno

    private(set) var plano: Plano

    init(
        nome: String,
        email: String,
        matricula: String,
        plano: Plano,
        nivel: NivelAluno = .iniciante
    ) {

        self.matricula = matricula
        self.plano = plano
        self.nivel = nivel

        super.init(nome: nome, email: email)
    }

    func atualizarPlano(novoPlano: Plano) {

        self.plano = novoPlano
    }

    func atualizarNivel(novoNivel: NivelAluno) {

        self.nivel = novoNivel
    }
}

protocol Aula {

    var nome: String { get }
    var instrutor: Instrutor { get }
    var categoria: CategoriaAula { get }
    var descricao: String { get }
}

class TurmaColetiva: Aula {

    let nome: String
    let instrutor: Instrutor
    let categoria: CategoriaAula
    let descricao: String

    let capacidadeMinima: Int
    let capacidadeMaxima: Int

    private(set) var alunosInscritos: [Aluno] = []

    init(
        nome: String,
        instrutor: Instrutor,
        categoria: CategoriaAula,
        descricao: String,
        capacidadeMinima: Int,
        capacidadeMaxima: Int
    ) {

        self.nome = nome
        self.instrutor = instrutor
        self.categoria = categoria
        self.descricao = descricao
        self.capacidadeMinima = capacidadeMinima
        self.capacidadeMaxima = capacidadeMaxima
    }

    func inscreverAluno(_ aluno: Aluno) {

        if alunosInscritos.count >= capacidadeMaxima {
            print("Turma lotada.")
            return
        }

        let alunoJaExiste = alunosInscritos.contains {
            $0.matricula == aluno.matricula
        }

        if alunoJaExiste {
            print("Aluno já inscrito.")
            return
        }

        alunosInscritos.append(aluno)

        print("\(aluno.nome) foi inscrito na turma \(nome).")
    }

    func turmaPodeIniciar() -> Bool {

        return alunosInscritos.count >= capacidadeMinima
    }
}

class TreinoPersonal: Aula {

    let nome: String
    let instrutor: Instrutor
    let categoria: CategoriaAula
    let descricao: String

    let aluno: Aluno

    init(
        nome: String,
        instrutor: Instrutor,
        categoria: CategoriaAula,
        descricao: String,
        aluno: Aluno
    ) {

        self.nome = nome
        self.instrutor = instrutor
        self.categoria = categoria
        self.descricao = descricao
        self.aluno = aluno
    }
}

let planoGolem = Plano(nome: "Plano Golem")

let ash = Aluno(
    nome: "Ash",
    email: "ash@pokemon.com",
    matricula: "PK001",
    plano: planoGolem
)

let misty = Aluno(
    nome: "Misty",
    email: "misty@pokemon.com",
    matricula: "PK002",
    plano: planoGolem
)

let brock = Instrutor(
    nome: "Brock",
    email: "brock@pokemon.com",
    especialidade: .musculacao
)

let turma = TurmaColetiva(
    nome: "Treino de Onix",
    instrutor: brock,
    categoria: .musculacao,
    descricao: "Treino focado em resistência física.",
    capacidadeMinima: 1,
    capacidadeMaxima: 2
)

turma.inscreverAluno(ash)
turma.inscreverAluno(ash)
turma.inscreverAluno(misty)
turma.inscreverAluno(ash)

print(turma.turmaPodeIniciar())

let treinoPersonal = TreinoPersonal(
    nome: "Treino Elite Pokémon",
    instrutor: brock,
    categoria: .funcional,
    descricao: "Treino exclusivo para mestres Pokémon.",
    aluno: ash
)

print(treinoPersonal.nome)

let esteiraPokemon = EquipamentoPokemon(
    nomeItem: "Esteira do Pikachu",
    funcionando: true
)

do {

    try esteiraPokemon.realizarReparo(data: "26/05/2026")

    print(esteiraPokemon.historicoManutencao)

} catch {

    print("Não foi possível realizar manutenção.")
}