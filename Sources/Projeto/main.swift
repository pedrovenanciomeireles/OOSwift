import Foundation

enum NivelAluno: String {
    case iniciante = "Treinador Iniciante"
    case intermediario = "Treinador Intermediário"
    case avancado = "Mestre Pokémon"
}

enum CategoriaAula: String, CaseIterable {
    case musculacao = "Treino de Pedra"
    case spinning = "Corrida do Rapidash"
    case yoga = "Meditação Psíquica"
    case funcional = "Treino Funcional Pokémon"
    case luta = "Batalha Pokémon"
}

class Plano {

    let nome: String
    let valorMensalidade: Double
    let incluiPersonalTrainer: Bool
    let limiteAulasColetivas: Int
    let duracaoMeses: Int

    init(
        nome: String,
        valorMensalidade: Double,
        incluiPersonalTrainer: Bool,
        limiteAulasColetivas: Int,
        duracaoMeses: Int
    ) {

        self.nome = nome
        self.valorMensalidade = valorMensalidade
        self.incluiPersonalTrainer = incluiPersonalTrainer
        self.limiteAulasColetivas = limiteAulasColetivas
        self.duracaoMeses = duracaoMeses
    }

    func descricaoPlano() -> String {

        return """
        Plano Pokémon: \(nome)
        Valor: R$ \(valorMensalidade)
        Inclui Mestre Pokémon: \(incluiPersonalTrainer ? "Sim" : "Não")
        Limite de batalhas coletivas: \(limiteAulasColetivas)
        Duração: \(duracaoMeses) meses
        """
    }
}

class CatalogoPlanos {

    static let geodude = Plano(
        nome: "Plano Geodude",
        valorMensalidade: 120.0,
        incluiPersonalTrainer: false,
        limiteAulasColetivas: 5,
        duracaoMeses: 1
    )

    static let graveler = Plano(
        nome: "Plano Graveler",
        valorMensalidade: 100.0,
        incluiPersonalTrainer: true,
        limiteAulasColetivas: 15,
        duracaoMeses: 3
    )

    static let golem = Plano(
        nome: "Plano Golem",
        valorMensalidade: 80.0,
        incluiPersonalTrainer: true,
        limiteAulasColetivas: 999,
        duracaoMeses: 12
    )

    static let planos: [Plano] = [
        geodude,
        graveler,
        golem
    ]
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

    override func getDescricao() -> String {

        return """
        ===== TREINADOR POKÉMON =====
        \(super.getDescricao())
        Matrícula: \(matricula)
        Nível: \(nivel.rawValue)
        Plano Atual: \(plano.nome)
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

    override func getDescricao() -> String {

        return """
        ===== LÍDER DE GINÁSIO =====
        \(super.getDescricao())
        Especialidade: \(especialidade.rawValue)
        """
    }
}

// Testes

let aluno = Aluno(
    nome: "Ash Ketchum",
    email: "ash@pokemon.com",
    matricula: "PK2026",
    plano: CatalogoPlanos.geodude
)

print(aluno.getDescricao())

print("\n⚡ Evoluindo treinador...\n")
sleep(2)

aluno.atualizarPlano(novoPlano: CatalogoPlanos.golem)
aluno.atualizarNivel(novoNivel: .avancado)

print(aluno.getDescricao())

let instrutor = Instrutor(
    nome: "Brock",
    email: "brock@pokemon.com",
    especialidade: .musculacao
)

print(instrutor.getDescricao())