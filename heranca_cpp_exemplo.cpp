#include <iostream>
#include <string>

// Classe base
class Veiculo {
protected:
    std::string marca;
    std::string modelo;
    int ano;

public:
    // Construtor da classe base
    Veiculo(std::string m, std::string mod, int a) : marca(m), modelo(mod), ano(a) {}

    // Método virtual para demonstrar polimorfismo
    virtual void exibirDetalhes() {
        std::cout << "Veículo: " << marca << " " << modelo << " (" << ano << ")" << std::endl;
    }

    // Método para obter ano
    int getAno() const {
        return ano;
    }

    // Destrutor virtual
    virtual ~Veiculo() {}
};

// Classe derivada
class Carro : public Veiculo {
private:
    int numeroPortas;

public:
    // Construtor da classe derivada
    Carro(std::string m, std::string mod, int a, int portas) 
        : Veiculo(m, mod, a), numeroPortas(portas) {}

    // Sobrescrita do método da classe base
    void exibirDetalhes() override {
        std::cout << "Carro: " << marca << " " << modelo << " (" << ano << ") - " 
                  << numeroPortas << " portas" << std::endl;
    }

    // Método específico da classe derivada
    int getNumeroPortas() const {
        return numeroPortas;
    }
};

// Classe derivada adicional para demonstrar herança
class Moto : public Veiculo {
private:
    bool temSidecar;

public:
    // Construtor da classe derivada
    Moto(std::string m, std::string mod, int a, bool sidecar = false) 
        : Veiculo(m, mod, a), temSidecar(sidecar) {}

    // Sobrescrita do método da classe base
    void exibirDetalhes() override {
        std::cout << "Moto: " << marca << " " << modelo << " (" << ano << ")";
        if (temSidecar) {
            std::cout << " (com sidecar)";
        }
        std::cout << std::endl;
    }

    // Método específico da classe derivada
    bool getTemSidecar() const {
        return temSidecar;
    }
};

int main() {
    // Criando objetos das classes
    Veiculo veic("Genérica", "Modelo Básico", 2020);
    Carro carro("Fiat", "Uno", 2022, 4);
    Moto moto("Honda", "CB500", 2023, false);
    Moto motoComSidecar("Harley-Davidson", "Street 750", 2021, true);

    // Demonstração de herança e polimorfismo
    std::cout << "Exemplo de Herança em C++:" << std::endl;
    std::cout << "===========================" << std::endl;

    veic.exibirDetalhes();
    carro.exibirDetalhes();
    moto.exibirDetalhes();
    motoComSidecar.exibirDetalhes();

    std::cout << std::endl;

    // Demonstração de acesso a membros protegidos e métodos específicos
    std::cout << "Detalhes específicos:" << std::endl;
    std::cout << "O carro " << carro.getAno() << " tem " << carro.getNumeroPortas() << " portas." << std::endl;
    std::cout << "A moto " << moto.getAno() << (moto.getTemSidecar() ? " tem" : " não tem") << " sidecar." << std::endl;

    return 0;
}