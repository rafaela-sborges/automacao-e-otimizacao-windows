Super Manutenção do Windows - Edição Avançada Completa
Este é um script de automação desenvolvido em Batch (.bat) para realizar uma manutenção profunda, correção de erros e otimização de desempenho em sistemas operacionais Windows. O script reúne em uma única interface comandos nativos e ferramentas avançadas do sistema para limpar arquivos temporários, reparar a imagem do sistema, otimizar o uso de memória RAM e atualizar aplicativos.
Funcionalidades por Fases
O script atua de forma sequencial dividido em 5 fases principais:
Fase 1: Liberação de Memória e Preparação do Sistema
Encerramento forçado de navegadores de internet (Google Chrome, Microsoft Edge e Mozilla Firefox) para liberar arquivos travados em cache.
Finalização de aplicações que rodam em segundo plano e consomem muita memória RAM, como OneDrive, Microsoft Teams, Spotify e Discord.
Fase 2: Reparo e Integridade da Imagem do Sistema
Limpeza completa do cache de DNS do sistema para resolver problemas de conectividade.
Reparo da imagem do sistema utilizando a ferramenta DISM (Deployment Image Servicing and Management).
Verificação e correção de arquivos corrompidos do sistema operacional através do comando SFC (System File Checker).
Redução e limpeza da pasta de componentes do sistema (WinSxS) eliminando duplicatas antigas e obsoletas.
Limpeza total de logs de eventos antigos do Windows acumulados ao longo do tempo.
Fase 3: Parada de Serviços e Limpeza Profunda de Arquivos e Caches
Interrupção temporária dos serviços do Windows Update e do Serviço de Transferência Inteligente em Segundo Plano (BITS) para desbloquear a remoção de arquivos temporários.
Remoção forçada de arquivos temporários do sistema e do usuário (Temp e %temp%).
Eliminação de dados antigos da pasta Prefetch e relatórios de erros gerados pelo Windows (WER).
Exclusão do cache de downloads antigos de atualizações já concluídas do Windows Update.
Limpeza do cache de Otimização de Entrega de arquivos duplicados na rede.
Esvaziamento completo da lixeira do sistema de todos os discos conectados.
Exclusão profunda de caches de navegação e códigos em cache do Microsoft Edge e Google Chrome.
Identificação e remoção de arquivos temporários e caches do aplicativo WhatsApp (versões Desktop Store e Legacy).
Limpeza de caches de sombreamento (Shaders) e DirectX do sistema de vídeo.
Eliminação do cache de patches e instaladores de programas obsoletos.
Fase 4: Otimização de Disco, Interface e Caches Visuais
Limpeza do cache de fontes do Windows.
Exclusão do cache de miniaturas de arquivos (thumbcache) para corrigir falhas de exibição de ícones.
Reinicialização automática e segura do Windows Explorer (interface gráfica do usuário) para aplicar as alterações nos caches visuais.
Renovação induzida do consumo de memória RAM através do reinício do serviço SysMain.
Identificação do tipo de armazenamento do computador executando de forma automatizada o comando TRIM para SSDs ou a desfragmentação tradicional para Discos Rígidos (HDs).
Recriação limpa e segura de todas as estruturas das pastas temporárias e de downloads que foram removidas anteriormente.
Fase 5: Ajustes de Desempenho e Atualizações
Criação e ativação automática do plano de energia nativo oculta "Desempenho Máximo" do Windows.
Reativação dos serviços do Windows Update e BITS previamente interrompidos.
Varredura, identificação e atualização silenciosa em lote de todos os aplicativos instalados no sistema utilizando o gerenciador de pacotes nativo Winget.
Pré-requisitos para Execução
Sistema Operacional: Windows 10 ou Windows 11.
Permissão de Administrador: O script faz modificações profundas em pastas protegidas e serviços cruciais, sendo obrigatório executá-lo com direitos elevados de administrador.
Conexão com a Internet: Necessária para que a etapa de atualização do Winget funcione corretamente e para os comandos de reparo online do DISM.
Como Utilizar o Script
1.
Baixe o arquivo do script com a extensão .bat (exemplo: manutencao.bat).
2.
Clique com o botão direito do mouse sobre o arquivo baixado.
3.
No menu de contexto que se abre, selecione a opção "Executar como administrador".
4.
Confirme a permissão na tela de Controle de Conta de Usuário (UAC), se solicitado.
5.
Siga as instruções em texto exibidas no terminal. O script fará uma pausa ao final de cada processo importante.
6.
Ao final da execução, digite "S" para reiniciar o computador imediatamente ou "N" para reiniciar manualmente mais tarde. É altamente recomendado reiniciar o comput    ador para concluir todas as correções.
Isenção de Responsabilidade
Este script realiza modificações em nível de administrador que removem arquivos de cache e logs de sistema. Recomenda-se salvar todos os trabalhos e fechar todos os programas abertos antes de iniciar a execução do script. Use por sua conta e risco em ambientes corporativos ou de produção.  
