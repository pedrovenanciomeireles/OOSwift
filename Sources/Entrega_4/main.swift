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

class Plano {

    let nome: String
    let incluiPersonalTrainer: Bool

    init(
        nome: String,
        incluiPersonalTrainer: Bool
    ) {

        self.nome = nome
        self.incluiPersonalTrainer = incluiPersonalTrainer
    }
}

class CatalogoPlanos {

    static let geodude = Plano(
        nome: "Plano Geodude",
        incluiPersonalTrainer: false
    )

    static let graveler = Plano(
        nome: "Plano Graveler",
        incluiPersonalTrainer: true
    )

    static let golem = Plano(
        nome: "Plano Golem",
        incluiPersonalTrainer: true
    )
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

    init(
        nomeItem: String,
        funcionando: Bool
    ) {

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

    init(
        nome: String,
        email: String
    ) {

        self.nome = nome
        self.email = email
    }

    func apresentar() {
        print(nome)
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

        super.init(
            nome: nome,
            email: email
        )
    }

    func atualizarPlano(
        novoPlano: Plano
    ) {

        self.plano = novoPlano
    }

    func atualizarNivel(
        novoNivel: NivelAluno
    ) {

        self.nivel = novoNivel
    }

    override func apresentar() {
        print("Aluno: \(nome)")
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

        super.init(
            nome: nome,
            email: email
        )
    }

    override func apresentar() {
        print("Instrutor: \(nome)")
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

    func inscreverAluno(
        _ aluno: Aluno
    ) {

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

class AcademiaPokemon {

    private(set) var alunos: [String: Aluno] = [:]

    private(set) var instrutores: [String: Instrutor] = [:]

    private(set) var equipamentos: [EquipamentoPokemon] = []

    private(set) var aulas: [Aula] = []

    func cadastrarAluno(
        _ aluno: Aluno
    ) -> Bool {

        if alunos[aluno.matricula] != nil {
            return false
        }

        let emailExiste = alunos.values.contains {
            $0.email == aluno.email
        }

        if emailExiste {
            return false
        }

        alunos[aluno.matricula] = aluno

        return true
    }

    func cadastrarInstrutor(
        _ instrutor: Instrutor
    ) -> Bool {

        if instrutores[instrutor.email] != nil {
            return false
        }

        instrutores[instrutor.email] = instrutor

        return true
    }

    func adicionarEquipamento(
        _ equipamento: EquipamentoPokemon
    ) {

        equipamentos.append(equipamento)
    }

    func adicionarAula(
        _ aula: Aula
    ) {

        aulas.append(aula)
    }

    func executarManutencaoLote(
        data: String
    ) -> [String] {

        var equipamentosComFalha: [String] = []

        for equipamento in equipamentos {

            do {

                try equipamento.realizarReparo(
                    data: data
                )

            } catch {

                equipamentosComFalha.append(
                    equipamento.nomeItem
                )
            }
        }

        return equipamentosComFalha
    }

    func agendarPersonal(
        aluno: Aluno,
        instrutor: Instrutor,
        categoria: CategoriaAula,
        descricao: String
    ) -> TreinoPersonal? {

        guard aluno.plano.incluiPersonalTrainer else {

            print("O plano do aluno não permite personal trainer.")

            return nil
        }

        let treino = TreinoPersonal(
            nome: "Treino Personal Pokémon",
            instrutor: instrutor,
            categoria: categoria,
            descricao: descricao,
            aluno: aluno
        )

        aulas.append(treino)

        return treino
    }
}

extension AcademiaPokemon {

    func gerarMetricas() -> [String: Int] {

        var equipamentosDanificados = 0

        for equipamento in equipamentos {

            if !equipamento.verificarRegularidade() {

                equipamentosDanificados += 1
            }
        }

        return [
            "Alunos": alunos.count,
            "Instrutores": instrutores.count,
            "Aulas": aulas.count,
            "Equipamentos Danificados": equipamentosDanificados
        ]
    }
}

// Testes

let academia = AcademiaPokemon()

let ash = Aluno(
    nome: "Ash",
    email: "ash@pokemon.com",
    matricula: "PK001",
    plano: CatalogoPlanos.golem,
    nivel: .avancado
)

let misty = Aluno(
    nome: "Misty",
    email: "misty@pokemon.com",
    matricula: "PK002",
    plano: CatalogoPlanos.geodude,
    nivel: .intermediario
)

let may = Aluno(
    nome: "May",
    email: "may@pokemon.com",
    matricula: "PK003",
    plano: CatalogoPlanos.graveler,
    nivel: .iniciante
)

let brock = Instrutor(
    nome: "Brock",
    email: "brock@pokemon.com",
    especialidade: .musculacao
)

let sabrina = Instrutor(
    nome: "Sabrina",
    email: "sabrina@pokemon.com",
    especialidade: .yoga
)

// Duplicidade

let ashDuplicado = Aluno(
    nome: "Ash Clone",
    email: "ash@pokemon.com",
    matricula: "PK001",
    plano: CatalogoPlanos.geodude
)

// Superlotação

let turmaPokemon = TurmaColetiva(
    nome: "Treino de Onix",
    instrutor: brock,
    categoria: .musculacao,
    descricao: "Treino de resistência",
    capacidadeMinima: 1,
    capacidadeMaxima: 2
)

turmaPokemon.inscreverAluno(ash)
turmaPokemon.inscreverAluno(misty)
turmaPokemon.inscreverAluno(may)

academia.adicionarAula(turmaPokemon)

// Personal Incompatível

academia.agendarPersonal(
    aluno: misty,
    instrutor: brock,
    categoria: .funcional,
    descricao: "Treino especial"
)

// Equipamento com Defeito

let esteira = EquipamentoPokemon(
    nomeItem: "Esteira do Pikachu",
    funcionando: true
)

let bicicleta = EquipamentoPokemon(
    nomeItem: "Bicicleta do Rapidash",
    funcionando: false
)

academia.adicionarEquipamento(esteira)
academia.adicionarEquipamento(bicicleta)

let falhas = academia.executarManutencaoLote(
    data: "10/06/2026"
)

print(falhas)

// Polimorfismo

let pessoas: [Pessoa] = [
    ash,
    misty,
    may,
    brock,
    sabrina
]

for pessoa in pessoas {
    pessoa.apresentar()
}

// Polimorfismo com "Aula"

let treinoPersonal = TreinoPersonal(
    nome: "Treino Elite Pokémon",
    instrutor: brock,
    categoria: .funcional,
    descricao: "Treino individual",
    aluno: ash
)

let aulas: [Aula] = [
    turmaPokemon,
    treinoPersonal
]

for aula in aulas {

    print(aula.nome)
    print(aula.descricao)
}

// Métricas

let metricas = academia.gerarMetricas()

for (chave, valor) in metricas {

    print("\(chave): \(valor)")
}