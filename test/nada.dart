//Estado local: para estado simples e isolados dentro do proprio widget

//Propagacao por construtores/callbacks: passagem direta de dados de pai para filho e eventos de filho para pai

//InheritedWidget: propaga dados eficientemente pela arvore de widgets para qualquer descendente sem necessidade de passar parametros em cada nivel do construtor

//Listenables: implementacao do padrao Observar para notificar componentes interessados sobre mudancas nos dados

//O flutter desenha a interface usando seu proprio mecanismo grafico, sem depender dos widgets nativos do Android ou IOS. Assim o visual e o comportamento ficam
// praticamente iguais nas duas plataformas

//O modelo imperativo diz passo a passo como mudar a interface. O declarativo descreve como a interface deve ficar
// a principal vantagem do declarativo eh facilitar a manutencao e atualizacao da interface principalmente em aplicativos complexos

//O statefulwidget eh dividido em duas classes porque o widget eh imutav el e a classe state guarda os dados que podem mudar
// o setState avisa o flutter que houve uma mudanca e atualiza a interface da tela.

//createState(): quando o flutter precisa exibir um statefulwidget ele chama o createstate para criar
//initState(): eh o metodo chamaado uma unica vez no  inicio da existencia do estado.Eh utilizado para configuracoes iniciais
// como inicializar variaveis ou configurar controladores
//build(): metodo responsavel por descrever a interface de usuario e retornar a arvore de widgets com base no estado atual
//setState(): notifica o framework de que o estado interno do objeto mudou. isso faz com que o flutter re execute o metodo build
// reconstruindo a UI com as informacoes atualizadas

//DefaultTabBar atua como gerenciador de estado do sistemas de abas.Fica no topo da arvore para que o tabBar e a tabBarView possam se comunicar de forma
// indireta

//tabBar eh a interface visual que exibe as abas clicaveis geralmente colocada na propriedade bottom do appbar

//tabBarView eh o widget exibido no corpo da tela que contem as paginas/conteudo e se sincroniza automaticamente com a aba relacionada na tabBar atraves
// do defaulttabcontroller

//Comparar a estrategia de compartilhamente de estado
//Construtores com callbacks pasam dados e funcoes manualmente entre os widgets
//InheritedWidget: compartilha dados varios widgets da arvore sem precisar passar por todos os intermediarios
//Vantagem: o InheritedWidget facilita o compartilhamento de estado e deixa o codigo mais organizado em aplicados grandes