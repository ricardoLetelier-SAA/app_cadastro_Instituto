// variaveis gerais
PImage img1, img2, imgInstagram, img4, img7;


Button btnHistoriaInstituto, btnCadastroMorador, btnListarMoradores, btnCadastroCesta, btnListarCestas, btnSobreNos,
       btnComoAjudar, btnSalvarMorador, btnSalvarCesta, btnInstagram;


String telaAtual = "menu";


ArrayList<String> moradores = new ArrayList<String>();
ArrayList<String> cestas = new ArrayList<String>();

TextBox nomeMoradorBox, cpfMoradorBox, nomeCestaBox, descricaoCestaBox, caixaSobre1, caixaSobre2;

String tituloTela = "Instituto Amparo e Vida";
String textoInformativo = "01. Desde 2019, o Instituto Amparo e Vida atua em prol da comunidade, fornecendo assistência alimentar e apoio social às famílias em situação de vulnerabilidade. \n\n02. Nosso Propósito: \nAcreditamos que cada gesto de cuidado pode mudar uma vida. Com o apoio de doadores, parceiros e voluntários, construímos caminhos de esperança e transformação que fortalecem famílias e comunidades inteiras. \n\n03. Explore e Inspire-se: \nDescubra nossa história, conheça nossos projetos e veja como sua contribuição faz a diferença. Cada clique é um convite para se conectar com o poder da solidariedade e fazer parte dessa corrente de amor e mudança.";
String textoHistoria = "01. O início de um sonho: Em 2019, um grupo de voluntários em Curitiba decidiu transformar empatia em ação. Liderados por Kamilla Monique, Cameron Williamson e Diego Moreira, nasceu o Instituto Amparo e Vida — uma união de pessoas guiadas pelo desejo de cuidar e gerar esperança onde ela mais falta. \n\n02. Cuidando com propósito: Desde então, o Instituto oferece atendimentos de saúde, campanhas sociais e ações solidárias que devolvem dignidade e bem-estar a comunidades vulneráveis. Cada doação se transforma em cuidado, alimento e novas oportunidades. \n\n03. Educação e transformação: Acreditando que o conhecimento liberta, o Instituto também promove cursos e atividades educativas que inspiram crescimento e inclusão social, fortalecendo famílias e comunidades. \n\n04. Unidos por um futuro melhor: Mais que uma instituição, o Amparo e Vida é uma corrente de solidariedade. Com apoio de doadores e parceiros, segue construindo um legado de empatia, esperança e transformação em Curitiba.";
String textoSobre = "01. Bem-vindo ao Instituto Amparo e Vida: \nDesde 2019, o Instituto Amparo e Vida atua em Curitiba como uma rede de solidariedade que transforma empatia em ação. Fundado por voluntários e profissionais comprometidos com o bem-estar social, o Instituto dedica-se a levar saúde, educação e dignidade a quem mais precisa. \n\n02. Nosso Propósito: \nAcreditamos que cada gesto de cuidado pode mudar uma vida. Com o apoio de doadores, parceiros e voluntários, construímos caminhos de esperança e transformação que fortalecem famílias e comunidades inteiras. \n\n03. Explore e Inspire-se: \nDescubra nossa história, conheça nossos projetos e veja como sua contribuição faz a diferença. Cada clique é um convite para se conectar com o poder da solidariedade e fazer parte dessa corrente de amor e mudança.";
String textoComoAjudar = "01. Doe e Faça a Diferença: \nSua doação em dinheiro, alimentos ou itens essenciais ajuda a fornecer cestas básicas, atendimentos de saúde e materiais escolares para famílias vulneráveis. Cada contribuição conta para transformar vidas. \n\n02. Seja Voluntário: \nJunte-se à nossa equipe de voluntários! Oferecemos oportunidades para ajudar em campanhas, eventos e atividades diárias. Seu tempo e dedicação são inestimáveis. \n\n03. Divulgue Nossa Causa: \nCompartilhe nossa missão nas redes sociais e incentive amigos e familiares a se envolverem. Juntos, ampliamos o impacto da solidariedade. \n\n04. Parcerias e Apoio Empresarial: \nEmpresas podem se tornar parceiras doando produtos, serviços ou patrocinando projetos. Entre em contato conosco para explorar possibilidades de colaboração. \n\n05. Junte-se a Nós! \nCom sua ajuda, o Instituto Amparo e Vida continua sendo um farol de esperança e transformação. Cada contribuição é um passo em direção a um amanhã mais humano, solidário e repleto de possibilidades.";



void setup() {
  size(950, 700);
  surface.setTitle("Instituto Amparo e Vida - Painel");
  // carregar imagens (coloque na pasta data)
  img1 = loadImage("imagem1.jpg");        // pode ser null se arquivo não existir
  img2 = loadImage("imagem2.jpg");
  imgInstagram = loadImage("instagram_icon.png");
  img4 = loadImage("image2.png");
  img7 = loadImage("images.png");        // nova imagem solicitada (aparece somente na tela "historia")

  // botões
  btnComoAjudar = new Button("Como Ajudar", 50, 0, 200, 40);
  btnHistoriaInstituto = new Button("História do Instituto", 50, 50, 200, 40);
  btnCadastroMorador = new Button("Cadastrar Morador", 50, 100, 200, 40);
  btnListarMoradores = new Button("Listar Moradores", 50, 150, 200, 40);
  btnCadastroCesta = new Button("Cadastrar Cesta", 50, 200, 200, 40);
  btnListarCestas = new Button("Listar Cestas", 50, 250, 200, 40);
  btnSobreNos = new Button("Sobre Nós", width - 220, height - 70, 150, 40);
  btnSalvarMorador = new Button("Salvar", 50, 220, 100, 35);
  btnSalvarCesta = new Button("Salvar", 50, 220, 100, 35);
  btnInstagram = new Button("Siga-nos no Instagram", 50, 550, 200, 40);

  // caixas de texto
  nomeMoradorBox = new TextBox(50, 120, 250, 30);
  cpfMoradorBox = new TextBox(50, 170, 250, 30);
  nomeCestaBox = new TextBox(50, 120, 250, 30);
  descricaoCestaBox = new TextBox(50, 170, 250, 30);
  caixaSobre1 = new TextBox(50, 520, 250, 30);
  caixaSobre2 = new TextBox(50, 570, 250, 30);
}

void draw() {
  background(240);

  if (telaAtual.equals("menu")) {
    drawMenu();
  } else if (telaAtual.equals("cadastroMorador")) {
    drawCadastroMorador();
  } else if (telaAtual.equals("listarMoradores")) {
    drawListarMoradores();
  } else if (telaAtual.equals("cadastroCesta")) {
    drawCadastroCesta();
  } else if (telaAtual.equals("listarCestas")) {
    drawListarCestas();
  } else if (telaAtual.equals("historia")) {
    drawHistoria();
  } else if (telaAtual.equals("sobre")) {
    drawSobre();
  } else if (telaAtual.equals("comoAjudar")) {
    drawComoAjudar();
  }
}

// tela do menu principal
void drawMenu() {
  textSize(24);
  fill(0);
  textAlign(CENTER, TOP);
  text("Menu Principal", width / 2, 20);

 
  btnComoAjudar.display();
  btnHistoriaInstituto.display();
  btnCadastroMorador.display();
  btnListarMoradores.display();
  btnCadastroCesta.display();
  btnListarCestas.display();
  btnSobreNos.display();

  
  textAlign(LEFT, TOP);
  textSize(20);
  text(tituloTela, 300, 50);
  textSize(14);
  text(textoInformativo, 300, 80, 450, 400);

  // imagem auxiliar img4
  float displayW = 644.0/2.5;
  if (img4 != null) {
    image(img4, 50 + displayW + 25, 300, img4.width/3.0, img4.height/3.0);
  }


  exibirImagensProporcionais();
}

// funcao p gera as imagens
void exibirImagensProporcionais() {
  float originalW = 644;
  float originalH = 863;
  float scaleFactor = 1.0/2.5;

  float displayW = originalW * scaleFactor;
  float displayH = originalH * scaleFactor;

  float imgX = 50;
  float imgY = 300;
  float spacing = 15;

  noFill();
  noStroke();
  rect(imgX - 10, imgY - 10, displayW + 20, (displayH * 2) + spacing + 20);

  if (img1 != null) image(img1, imgX, imgY, displayW, displayH);
  if (img2 != null) image(img2, imgX, imgY + displayH + spacing, displayW, displayH);
}

// tela historia
void drawHistoria() {
  fill(0);
  textAlign(LEFT, TOP);
  textSize(22);
  text("História do Instituto", 50, 50);

  textSize(14);
  text(textoHistoria, 50, 100, 800, 450);

  text("Pressione = para voltar ao menu.", 50, height - 40);

  // >>> exibir img7 (apenas nesta tela), centralizada na parte inferior
  if (img7 != null) {
    // escala proporcional: ajustável
    float scale = 0.45; // fator de escala — ajuste se quiser maior/menor
    float w = img7.width * scale;
    float h = img7.height * scale;

    // garantir que não ultrapasse a largura da janela
    if (w > width - 100) {
      float s = (width - 100) / w;
      w *= s;
      h *= s;
    }

    float x = (width - w) / 2;
    float y = height - h - 60; // um pouco acima da borda inferior
    image(img7, x, y, w, h);
  }
}

// tela sobre nos
void drawSobre() {
  fill(0);
  textAlign(LEFT, TOP);
  textSize(22);
  text("Sobre Nós", 50, 50);
  textSize(14);
  text(textoSobre, 50, 100, 800, 500);
  text("Pressione = para voltar ao menu.", 50, height - 50);

  exibirImagensCentroInferior();
}

// funcao p gera as imagens la em baixo
void exibirImagensCentroInferior() {
  float scaleFactor = 1.0/3.0;
  float displayW = 644 * scaleFactor;
  float displayH = 863 * scaleFactor;

  float centerX = width / 2;
  float imgY = height - displayH - 50;
  float spacing = 20;

  if (img1 != null) image(img1, centerX - displayW/2, imgY, displayW, displayH);
  if (img2 != null) image(img2, centerX + displayW/2 + spacing, imgY, displayW, displayH);
}

// ------------------ TELA COMO AJUDAR ------------------
void drawComoAjudar() {
  fill(0);
  textAlign(LEFT, TOP);
  textSize(22);
  text("Como Ajudar", 50, 50);
  textSize(14);
  text(textoComoAjudar, 50, 100, 800, 500);
  text("Pressione = para voltar ao menu.", 50, height - 50);

  btnInstagram.display();
  if (imgInstagram != null) image(imgInstagram, btnInstagram.x + btnInstagram.w + 10, btnInstagram.y, 40, 40);
}

// tela cadastrar morador
void drawCadastroMorador() {
  fill(0);
  textAlign(LEFT, TOP);
  textSize(20);
  text("Cadastro de Morador", 50, 50);
  textSize(14);

  text("Nome:", 50, 108);
  nomeMoradorBox.display();
  text("CPF:", 50, 162);
  cpfMoradorBox.display();

  btnSalvarMorador.display();

  if (btnSalvarMorador.isClicked()) {
    if (nomeMoradorBox.text.length() > 0 && cpfMoradorBox.text.length() > 0) {
      moradores.add(nomeMoradorBox.text + " - " + cpfMoradorBox.text);
      nomeMoradorBox.text = "";
      cpfMoradorBox.text = "";
    }
  }

  text("Pressione = para voltar ao menu.", 180, 280);
}

// lista moradores
void drawListarMoradores() {
  fill(0);
  textAlign(LEFT, TOP);
  textSize(20);
  text("Lista de Moradores", 50, 50);
  textSize(14);

  int y = 100;
  for (String m : moradores) {
    text("- " + m, 50, y);
    y += 20;
  }

  text("Pressione = para voltar ao menu.", 50, height - 50);
}

// cadastrar nova cesta
void drawCadastroCesta() {
  fill(0);
  textAlign(LEFT, TOP);
  textSize(20);
  text("Cadastro de Cesta", 50, 50);
  textSize(14);

  text("Nome da Cesta:", 50, 108);
  nomeCestaBox.display();
  text("Descrição:", 50, 162);
  descricaoCestaBox.display();

  btnSalvarCesta.display();

  if (btnSalvarCesta.isClicked()) {
    if (nomeCestaBox.text.length() > 0 && descricaoCestaBox.text.length() > 0) {
      cestas.add(nomeCestaBox.text + " - " + descricaoCestaBox.text);
      nomeCestaBox.text = "";
      descricaoCestaBox.text = "";
    }
  }

  text("Pressione = para voltar ao menu.", 180, 280);
}

// tela de listar as cestas
void drawListarCestas() {
  fill(0);
  textAlign(LEFT, TOP);
  textSize(20);
  text("Lista de Cestas", 50, 50);
  textSize(14);

  int y = 100;
  for (String c : cestas) {
    text("- " + c, 50, y);
    y += 20;
  }

  text("Pressione = para voltar ao menu.", 50, height - 50);
}

// ------------------ EVENTOS DE CLIQUE ------------------
void mousePressed() {
  if (telaAtual.equals("menu")) {
    if (btnComoAjudar.isClicked()) telaAtual = "comoAjudar";
    else if (btnHistoriaInstituto.isClicked()) telaAtual = "historia";
    else if (btnCadastroMorador.isClicked()) telaAtual = "cadastroMorador";
    else if (btnListarMoradores.isClicked()) telaAtual = "listarMoradores";
    else if (btnCadastroCesta.isClicked()) telaAtual = "cadastroCesta";
    else if (btnListarCestas.isClicked()) telaAtual = "listarCestas";
    else if (btnSobreNos.isClicked()) telaAtual = "sobre";
  } 
  else if (telaAtual.equals("comoAjudar")) {
    if (btnInstagram.isClicked()) {
      link("https://www.instagram.com/institutoamparobr/");
    }
  }

  nomeMoradorBox.mousePressed();
  cpfMoradorBox.mousePressed();
  nomeCestaBox.mousePressed();
  descricaoCestaBox.mousePressed();
  caixaSobre1.mousePressed();
  caixaSobre2.mousePressed();
}

void keyPressed() {
  if (key == '=') telaAtual = "menu";

  nomeMoradorBox.keyPressed(key);
  cpfMoradorBox.keyPressed(key);
  nomeCestaBox.keyPressed(key);
  descricaoCestaBox.keyPressed(key);
  caixaSobre1.keyPressed(key);
  caixaSobre2.keyPressed(key);
}

// classe pra criar os botoes
class Button {
  String label;
  int x, y, w, h;

  Button(String label, int x, int y, int w, int h) {
    this.label = label;
    this.x = x;
    this.y = y;
    this.w = w;
    this.h = h;
  }

  void display() {
    fill(200);
    stroke(0);
    rect(x, y, w, h, 10);
    fill(0);
    textAlign(CENTER, CENTER);
    textSize(14);
    text(label, x + w / 2, y + h / 2);
  }

  boolean isClicked() {
    // Verifica a posição do mouse quando o mouse estiver pressionado
    return mousePressed && mouseX > x && mouseX < x + w && mouseY > y && mouseY < y + h;
  }
}

// classe pros textos nas caixas e etc
class TextBox {
  int x, y, w, h;
  String text = "";
  boolean active = false;

  TextBox(int x, int y, int w, int h) {
    this.x = x;
    this.y = y;
    this.w = w;
    this.h = h;
  }

  void display() {
    stroke(0);
    fill(active ? 255 : 230);
    rect(x, y, w, h, 5);
    fill(0);
    textAlign(LEFT, CENTER);
    text(text, x + 5, y + h / 2);
  }

  void mousePressed() {
    active = (mouseX > x && mouseX < x + w && mouseY > y && mouseY < y + h);
  }

  void keyPressed(char key) {
    if (active) {
      if (key == BACKSPACE) {
        if (text.length() > 0) text = text.substring(0, text.length() - 1);
      } else if (key != CODED && key != ENTER && key != RETURN) {
        // limitar caracteres imprimíveis (32..126)
        if (key >= 32 && key <= 126) text += key;
      }
    }
  }
}
