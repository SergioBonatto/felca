command! ValidacaoDigital call ValidacaoDigital()

function! ValidacaoDigital()
    tabnew
    setlocal buftype=nofile bufhidden=wipe noswapfile nobuflisted
    setlocal nonumber norelativenumber nocursorline
    setlocal nospell nowrap
    setlocal modifiable

    call setline(1, [
                \ '======================================================',
                \ '   SISTEMA NACIONAL DE VALIDAÇÃO DIGITAL DO EDITOR    ',
                \ '======================================================',
                \ '',
                \ '  A utilização do Vim requer autenticação civil prévia.',
                \ '',
                \ '  CPF: ____________________________________________',
                \ '',
                \ '  RG anexado: [ ] Sim    [ ] Não',
                \ '',
                \ '  Status: aguardando validação digital...',
                \ '',
                \ '  Pressione ENTER para iniciar verificação.',
                \ '',
                \ '======================================================'
                \ ])

    setlocal nomodifiable
    nnoremap <buffer> <CR> :call ValidarUsuario()<CR>
endfunction

function! ValidarUsuario()
    let cpf = input('CPF: ')
    let rg = confirm('RG anexado?', "&Sim\n&Não")

    setlocal modifiable
    call append(line('$'), '')
    call append(line('$'), 'Iniciando verificação...')
    call append(line('$'), 'CPF informado: ' . cpf)

    if rg == 1
        call append(line('$'), 'RG: anexado')
    else
        call append(line('$'), 'RG: não anexado')
    endif

    call append(line('$'), 'Erro: validação digital pendente junto ao órgão competente.')
    call append(line('$'), 'Acesso ao Vim temporariamente restrito.')
    call append(line('$'), 'Pressione :q para encerrar.')

    setlocal nomodifiable
endfunction
