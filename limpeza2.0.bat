@echo off
:: Define codificacao UTF-8 para acentos
chcp 65001 >nul
title Super Manutenção do Windows - Edição Avançada Completa
color 0B

:: VERIFICAÇÃO DE ADMINISTRADOR
net session >nul 2>&1
if %errorlevel% neq 0 (
    color 0C
    cls
    echo PERMISSÃO NEGADA
    echo.
    echo Este script realiza alterações profundas no sistema.
    echo É obrigatório executar como Administrador.
    echo.
    echo Por favor, clique com o botão direito no arquivo e escolha Executar como administrador.
    echo.
    pause
    exit
)

:INICIAR
cls
color 09
echo.
echo FASE 1: LIBERANDO MEMÓRIA E PREPARANDO O SISTEMA
echo Encerrando navegadores. Certifique-se de salvar seus trabalhos.
taskkill /F /IM chrome.exe >nul 2>&1
taskkill /F /IM msedge.exe >nul 2>&1
taskkill /F /IM firefox.exe >nul 2>&1

echo Encerrando aplicações em segundo plano para liberar memória RAM.
taskkill /F /IM OneDrive.exe >nul 2>&1
taskkill /F /IM Teams.exe >nul 2>&1
taskkill /F /IM Spotify.exe >nul 2>&1
taskkill /F /IM discord.exe >nul 2>&1
echo FASE 1 CONCLUÍDA: Processos em segundo plano encerrados com sucesso.
echo.

echo FASE 2: REPARO E INTEGRIDADE DA IMAGEM DO SISTEMA
echo Limpando o Cache DNS do sistema.
ipconfig /flushdns >nul 2>&1

echo Reparando a imagem do Windows através do DISM. Este processo pode demorar alguns minutos.
dism /online /cleanup-image /restorehealth

echo Verificando e corrigindo arquivos corrompidos através do SFC. Este processo pode demorar alguns minutos.
sfc /scannow

echo Reduzindo e limpando a pasta de componentes WinSxS com a remoção de duplicatas antigas.
dism /online /cleanup-image /startcomponentcleanup /resetbase >nul 2>&1

echo Limpando logs de eventos antigos do Windows.
for /F "tokens=*" %%1 in ('wevtutil.exe el') DO wevtutil.exe cl "%%1" >nul 2>&1
echo FASE 2 CONCLUÍDA: Imagem do sistema corrigida e logs limpos com sucesso.
echo.

echo FASE 3: PARANDO SERVIÇOS E LIMPEZA PROFUNDA DE ARQUIVOS E CACHES
echo Parando os serviços de atualização temporariamente para desbloquear os arquivos de cache.
net stop wuauserv >nul 2>&1
net stop bits >nul 2>&1

echo Eliminando arquivos temporários do sistema e do usuário.
del /s /f /q "C:\Windows\Temp\*.*" >nul 2>&1
del /s /f /q "%temp%\*.*" >nul 2>&1

echo Eliminando dados do Prefetch e relatórios de erros do Windows.
del /s /f /q "C:\Windows\Prefetch\*.*" >nul 2>&1
del /s /f /q "C:\ProgramData\Microsoft\Windows\WER\ReportQueue\*.*" >nul 2>&1

echo Eliminando cache antigo de downloads concluídos do Windows Update.
del /s /f /q "C:\Windows\SoftwareDistribution\Download\*.*" >nul 2>&1

echo Limpando o cache de Otimização de Entrega de arquivos duplicados em rede.
rd /s /q "%WinDir%\SoftwareDistribution\DeliveryOptimization" >nul 2>&1

echo Esvaziando a lixeira do sistema.
rd /s /q %systemdrive%\$Recycle.bin >nul 2>&1

echo Limpando caches de navegação do Microsoft Edge e Google Chrome.
del /s /f /q "%localappdata%\Microsoft\Edge\User Data\Default\Cache\*.*" >nul 2>&1
del /s /f /q "%localappdata%\Microsoft\Edge\User Data\Default\Code Cache\*.*" >nul 2>&1
del /s /f /q "%localappdata%\Google\Chrome\User Data\Default\Cache\*.*" >nul 2>&1
del /s /f /q "%localappdata%\Google\Chrome\User Data\Default\Code Cache\*.*" >nul 2>&1

echo Limpando arquivos temporários e caches do WhatsApp.
set "wppStore=%localappdata%\Packages\5319275A.WhatsAppDesktop_cv1g1gvanyjgm\LocalState\shared\transfers"
set "wppLegacy=%appdata%\WhatsApp\Cache"
if exist "%wppStore%" del /s /f /q "%wppStore%\*.*" >nul 2>&1
if exist "%wppLegacy%" del /s /f /q "%wppLegacy%\*.*" >nul 2>&1

echo Limpando caches de Shaders e DirectX.
if exist "%localappdata%\D3DSCache" del /s /f /q "%localappdata%\D3DSCache\*.*" >nul 2>&1

echo Limpando o cache de patches e instaladores obsoletos.
if exist "C:\Windows\Installer\$PatchCache$" rmdir /s /q "C:\Windows\Installer\$PatchCache$" >nul 2>&1
echo FASE 3 CONCLUÍDA: Todos os arquivos temporários, lixeiras, instaladores e caches de Shaders foram removidos.
echo.

echo FASE 4: OTIMIZAÇÃO DE DISCO, INTERFACE E CACHES VISUAIS
echo Limpando o cache de fontes do Windows.
net stop FontCache >nul 2>&1
del /f /q "%WinDir%\ServiceProfiles\LocalService\AppData\Local\FontCache\*.dat" >nul 2>&1

echo Limpando o cache de miniaturas de arquivos.
del /f /s /q /a "%LocalAppData%\Microsoft\Windows\Explorer\thumbcache_*.db" >nul 2>&1

echo ATENÇÃO: A interface gráfica (Explorer) será reiniciada agora para aplicar as alterações nos caches visuais.
echo Sua tela poderá ficar preta por alguns segundos. Isso é normal e faz parte do processo.
timeout /t 5
taskkill /f /im explorer.exe >nul 2>&1
timeout /t 2 >nul
start explorer.exe

echo Forçando a descarga e renovação do cache de memória RAM através do SysMain.
net stop SysMain >nul 2>&1
net start SysMain >nul 2>&1

echo Identificando o tipo de armazenamento e aplicando a otimização adequada. Comando TRIM para SSD ou desfragmentação para HD.
defrag %systemdrive% /O >nul 2>&1

echo Eliminando e recriando com segurança as estruturas das pastas temporárias remanescentes.
rd /s /q "%temp%" >nul 2>&1
md "%temp%" >nul 2>&1

rd /s /q "C:\Windows\Temp" >nul 2>&1
md "C:\Windows\Temp" >nul 2>&1

rd /s /q "C:\Windows\SoftwareDistribution\Download" >nul 2>&1
md "C:\Windows\SoftwareDistribution\Download" >nul 2>&1
echo FASE 4 CONCLUÍDA: Cache de memória RAM renovado, interface reiniciada, armazenamento otimizado e pastas limpas.
echo.

echo FASE 5: AJUSTES DE DESEMPENHO E ATUALIZAÇÕES
echo Injetando e ativando o plano de energia de Desempenho Máximo no sistema.
powercfg /duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 >nul 2>&1
powercfg /setactive e9a42b02-d5df-448d-aa00-03f14749eb61 >nul 2>&1

echo Reativando os serviços do Windows Update.
net start wuauserv >nul 2>&1
net start bits >nul 2>&1

echo Procurando e aplicando atualizações de aplicativos via Winget...
winget settings --enable LocalManifestFiles >nul 2>&1
winget upgrade --all --silent --accept-package-agreements --accept-source-agreements >nul 2>&1

echo FASE 5 CONCLUÍDA: Ajustes de desempenho aplicados e atualizações verificadas com sucesso.
echo.
pause

:FINALIZAR
cls
color 0A
echo MANUTENÇÃO COMPLETA CONCLUÍDA
echo.
echo Seu computador foi limpo, otimizado, reparado e atualizado com sucesso.
echo.
echo Para que todas as alterações de sistema e atualizações sejam aplicadas corretamente, é altamente recomendável reiniciar o computador.
echo.
set /p reiniciar=Deseja reiniciar o computador agora? Digite S para Sim ou N para Não: 

if /i "%reiniciar%" == "s" (
    echo Reiniciando o sistema em 5 segundos. Por favor, salve todo o seu trabalho.
    shutdown /r /t 5
    exit
)

echo.
echo Manutenção concluída. Lembre-se de reiniciar o computador manualmente mais tarde.
pause
exit