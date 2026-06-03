<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Entregador - Controle de Ganhos</title>
  <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'%3E%3Crect width='64' height='64' rx='14' fill='%23ff4d1c'/%3E%3Ctext x='50%25' y='54%25' dominant-baseline='middle' text-anchor='middle' font-size='36' font-family='Arial'%3E🛵%3C/text%3E%3C/svg%3E">
  <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Nunito:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="style.css">
</head>
<body>
<div class="app">

  <!-- ═══════════════ HEADER ═══════════════ -->
  <header>
    <div class="logo">
      <div class="logo-icon">🛵</div>
      <h1>Entregador <span>- Controle de Ganhos</span></h1>
    </div>
    <div class="header-right">
      <div class="month-nav" id="monthNav">
        <button onclick="changeMonth(-1)">‹</button>
        <div class="month-label" id="monthLabel"></div>
        <button onclick="changeMonth(1)">›</button>
      </div>
      <div class="year-nav" id="yearNav">
        <button onclick="changeAnualYear(-1)">‹</button>
        <div class="year-label" id="yearLabel"></div>
        <button onclick="changeAnualYear(1)">›</button>
      </div>
      <button class="icon-btn" onclick="exportCSV()" title="Exportar CSV">📥</button>
      <span id="syncBadge" style="font-size:11px;font-weight:600;min-width:100px;text-align:right"></span>
      <button class="profile-chip" id="profileChip" onclick="openProfile()">
        <span class="profile-chip-icon" id="profileVehicleIcon">🛵</span>
        <div class="profile-chip-info">
          <span class="profile-chip-name" id="profileName">Configurar perfil</span>
          <span class="profile-chip-sub"  id="profileSub"></span>
        </div>
        <span class="profile-chip-edit">✏️</span>
      </button>
    </div>
  </header>

  <!-- ═══════════════ TABS ═══════════════ -->
  <div class="tabs">
    <button class="tab active" onclick="switchView('calendario', this)">📅 Calendário</button>
    <button class="tab"        onclick="switchView('promocoes',  this)">🎁 Promoções</button>
    <button class="tab"        onclick="switchView('gorjetas',   this)">💰 Gorjetas</button>
    <button class="tab"        onclick="switchView('resumo',     this)">📊 Resumo</button>
    <button class="tab"        onclick="switchView('anual',      this)">📆 Anual</button>
  </div>

  <!-- ═══════════════ STATS BAR ═══════════════ -->
  <div class="stats-bar">
    <div class="stat-card ifood">
      <div class="stat-label"><span class="stat-dot"></span><span id="statIfoodLabel">IFOOD</span></div>
      <div class="stat-value" id="statIfood">R$ 0,00</div>
      <div class="stat-sub"   id="statIfoodDays">0 dias</div>
    </div>
    <div class="stat-card food99">
      <div class="stat-label"><span class="stat-dot"></span><span id="stat99foodLabel">99FOOD</span></div>
      <div class="stat-value" id="stat99food">R$ 0,00</div>
      <div class="stat-sub"   id="stat99foodDays">0 dias</div>
    </div>
    <div class="stat-card uber">
      <div class="stat-label"><span class="stat-dot"></span><span id="statUberLabel">UBER EATS</span></div>
      <div class="stat-value" id="statUber">R$ 0,00</div>
      <div class="stat-sub"   id="statUberDays">0 dias</div>
    </div>
    <div class="stat-card total">
      <div class="stat-label"><span class="stat-dot"></span><span id="statTotalLabel">TOTAL DO MÊS</span></div>
      <div class="stat-value" id="statTotal">R$ 0,00</div>
      <div class="stat-sub"   id="statTotalDays">0 dias trabalhados</div>
      <div class="stat-sub2"  id="statTotalPromo"   style="display:none"></div>
      <div class="stat-sub2"  id="statTotalGorjeta" style="display:none;color:var(--gorjeta)"></div>
      <div class="stat-meta-bar"><div class="stat-meta-bar-fill" id="statMetaBar" style="width:0%"></div></div>
    </div>
  </div>

  <!-- ═══════════════ VIEW: CALENDÁRIO ═══════════════ -->
  <div id="view-calendario" class="view active">
    <div class="main-layout">
      <div class="calendar-section">
        <div class="calendar-top-bar">
          <div class="cal-counter">
            <strong class="c-work" id="calWorked">0</strong> dias trabalhados &nbsp;·&nbsp;
            <strong class="c-goal" id="calGoalMet">0</strong> metas batidas &nbsp;·&nbsp;
            <strong style="color:var(--accent)" id="calHours">0h</strong> trabalhadas
          </div>
          <div class="cal-days-left" id="calDaysLeft"></div>
        </div>
        <div class="calendar-header">
          <div class="wknd">DOM</div><div>SEG</div><div>TER</div>
          <div>QUA</div><div>QUI</div><div>SEX</div><div class="wknd">SÁB</div>
        </div>
        <div class="calendar-grid" id="calendarGrid"></div>
      </div>

      <div class="sidebar">
        <!-- META -->
        <div class="panel">
          <div class="panel-header"><span class="panel-title">🎯 Meta Diária</span></div>
          <div class="panel-body">
            <div class="goal-display">
              <div class="goal-amount" id="goalDisplay">R$ 0,00</div>
              <div class="goal-label">por dia</div>
            </div>
            <div class="currency-input">
              <span class="currency-prefix">R$</span>
              <input type="number" id="goalInput" placeholder="0,00" min="0" step="0.01" oninput="updateGoal()">
            </div>
          </div>
        </div>

        <!-- DISTRIBUIÇÃO -->
        <div class="panel">
          <div class="panel-header"><span class="panel-title">📈 Distribuição</span></div>
          <div class="chart-container">
            <div class="bar-chart"  id="barChart"></div>
            <div class="bar-labels" id="barLabels"></div>
          </div>
          <div class="progress-section">
            <div class="progress-item">
              <div class="progress-row">
                <span class="progress-name"><span style="color:var(--ifood)">●</span> iFood</span>
                <span class="progress-pct" id="pctIfood">0%</span>
              </div>
              <div class="progress-bar"><div class="progress-fill" id="fillIfood" style="width:0%;background:var(--ifood)"></div></div>
            </div>
            <div class="progress-item">
              <div class="progress-row">
                <span class="progress-name"><span style="color:var(--food99)">●</span> 99Food</span>
                <span class="progress-pct" id="pct99food">0%</span>
              </div>
              <div class="progress-bar"><div class="progress-fill" id="fill99food" style="width:0%;background:var(--food99)"></div></div>
            </div>
            <div class="progress-item">
              <div class="progress-row">
                <span class="progress-name"><span style="color:var(--uber-accent)">●</span> Uber Eats</span>
                <span class="progress-pct" id="pctUber">0%</span>
              </div>
              <div class="progress-bar"><div class="progress-fill" id="fillUber" style="width:0%;background:var(--uber-accent)"></div></div>
            </div>
          </div>
          <div class="legend">
            <div class="legend-item"><div class="legend-dot" style="background:var(--ifood)"></div>iFood</div>
            <div class="legend-item"><div class="legend-dot" style="background:var(--food99)"></div>99Food</div>
            <div class="legend-item"><div class="legend-dot" style="background:var(--uber-accent)"></div>Uber</div>
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- ═══════════════ VIEW: PROMOÇÕES ═══════════════ -->
  <div id="view-promocoes" class="view">
    <div class="promo-add-form">
      <div class="section-title">✨ Registrar Promoção</div>
      <div class="promo-form-grid">
        <div class="form-group"><label>Nome / Descrição</label><input type="text" id="promoName" placeholder="Ex: Turbo, Incentivo..."></div>
        <div class="form-group"><label>Plataforma</label>
          <select id="promoPlatform">
            <option value="ifood">🔴 iFood</option>
            <option value="food99">🟠 99Food</option>
            <option value="uber">🟢 Uber Eats</option>
            <option value="outro">⚫ Outro</option>
          </select>
        </div>
        <div class="form-group"><label>Valor (R$)</label>
          <div class="currency-input"><span class="currency-prefix">R$</span><input type="number" id="promoValue" placeholder="0,00" min="0" step="0.01"></div>
        </div>
        <div class="form-group"><label>Data</label><input type="date" id="promoDate"></div>
        <button class="btn btn-primary" onclick="addPromo()" style="align-self:end">+ Adicionar</button>
      </div>
    </div>
    <div class="promo-plat-totals">
      <div class="promo-plat-card"><div class="promo-plat-card-name">🔴 iFood</div><div class="promo-plat-card-val" id="promoPlatIfood" style="color:var(--ifood)">R$ 0,00</div></div>
      <div class="promo-plat-card"><div class="promo-plat-card-name">🟠 99Food</div><div class="promo-plat-card-val" id="promoPlatFood99" style="color:var(--food99)">R$ 0,00</div></div>
      <div class="promo-plat-card"><div class="promo-plat-card-name">🟢 Uber Eats</div><div class="promo-plat-card-val" id="promoPlatUber" style="color:var(--uber-accent)">R$ 0,00</div></div>
      <div class="promo-plat-card"><div class="promo-plat-card-name">⚫ Outro</div><div class="promo-plat-card-val" id="promoPlatOutro" style="color:var(--text2)">R$ 0,00</div></div>
    </div>
    <div class="list-wrap">
      <div class="panel-header">
        <span class="panel-title">🎁 Promoções Registradas</span>
        <span class="badge-purple" id="promoTotalBadge">R$ 0,00</span>
      </div>
      <div class="list-scroll" id="promosList"></div>
    </div>
  </div>

  <!-- ═══════════════ VIEW: GORJETAS ═══════════════ -->
  <div id="view-gorjetas" class="view">
    <div class="gorjeta-summary">
      <div class="gorjeta-summary-card"><div class="gorjeta-summary-label">Total este mês</div><div class="gorjeta-summary-val" id="gorjetaTotalMes">R$ 0,00</div></div>
      <div class="gorjeta-summary-card"><div class="gorjeta-summary-label">Quantidade</div><div class="gorjeta-summary-val" id="gorjetaQtdMes">0</div></div>
      <div class="gorjeta-summary-card"><div class="gorjeta-summary-label">Média por gorjeta</div><div class="gorjeta-summary-val" id="gorjetaMediaMes">R$ 0,00</div></div>
      <div class="gorjeta-summary-card"><div class="gorjeta-summary-label">Maior gorjeta</div><div class="gorjeta-summary-val" id="gorjetaMaiorMes">—</div></div>
    </div>
    <div class="promo-add-form">
      <div class="section-title" style="color:var(--gorjeta)">💰 Registrar Gorjeta</div>
      <div class="gorjeta-form-grid">
        <div class="form-group"><label>Valor (R$)</label>
          <div class="currency-input"><span class="currency-prefix">R$</span><input type="number" id="gorjetaValue" placeholder="0,00" min="0" step="0.01"></div>
        </div>
        <div class="form-group"><label>Descrição (opcional)</label><input type="text" id="gorjetaDesc" placeholder="Ex: Cliente satisfeito..."></div>
        <div class="form-group"><label>Data</label><input type="date" id="gorjetaDate"></div>
        <button class="btn btn-primary" onclick="addGorjeta()" style="align-self:end;background:var(--gorjeta);box-shadow:0 0 16px rgba(245,158,11,0.3)">+ Adicionar</button>
      </div>
    </div>
    <div class="list-wrap">
      <div class="panel-header">
        <span class="panel-title">💰 Gorjetas Registradas</span>
        <span class="badge-gorjeta" id="gorjetaBadge">R$ 0,00</span>
      </div>
      <div class="list-scroll" id="gorjetasList"></div>
    </div>
  </div>

  <!-- ═══════════════ VIEW: RESUMO ═══════════════ -->
  <div id="view-resumo" class="view">
    <div class="resumo-grid">
      <div class="resumo-card"><div class="resumo-card-title">Total Delivery do Mês</div><div class="resumo-big" id="resumoTotal">R$ 0,00</div><div class="resumo-sub" id="resumoSubTotal">0 dias trabalhados</div></div>
      <div class="resumo-card"><div class="resumo-card-title">Promoções do Mês</div><div class="resumo-big" id="resumoPromo" style="color:var(--promo)">R$ 0,00</div><div class="resumo-sub" id="resumoSubPromo">0 promoções</div><div class="resumo-promo-breakdown" id="resumoPromoBreakdown" style="display:none"></div></div>
      <div class="resumo-card"><div class="resumo-card-title">Gorjetas do Mês</div><div class="resumo-big" id="resumoGorjeta" style="color:var(--gorjeta)">R$ 0,00</div><div class="resumo-sub" id="resumoSubGorjeta">0 gorjetas</div><div class="resumo-sub" id="resumoAvgGorjeta" style="color:var(--gorjeta);font-weight:600;margin-top:4px"></div></div>
      <div class="resumo-card"><div class="resumo-card-title">Melhor Dia</div><div class="resumo-big" id="resumoBestDay" style="color:var(--success)">—</div><div class="resumo-sub" id="resumoBestDayDate">—</div></div>
      <div class="resumo-card"><div class="resumo-card-title">Média Diária</div><div class="resumo-big" id="resumoAvg" style="color:var(--warning)">R$ 0,00</div><div class="resumo-sub">nos dias trabalhados</div></div>
      <div class="resumo-card"><div class="resumo-card-title">Horas Trabalhadas</div><div class="resumo-big" id="resumoHoras" style="color:var(--accent)">0h 0min</div><div class="resumo-sub" id="resumoHorasSub">no mês</div></div>
    </div>
    <div class="meta-panel">
      <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:14px;flex-wrap:wrap;gap:8px;">
        <div><div style="font-family:'Nunito',sans-serif;font-size:16px;font-weight:800;">Meta do Mês</div><div style="font-size:11px;color:var(--text3);margin-top:2px;">Meta diária × 22 dias úteis estimados</div></div>
        <div style="font-family:'Nunito',sans-serif;font-size:28px;font-weight:800;color:var(--warning)" id="resumoMetaMes">R$ 0,00</div>
      </div>
      <div class="progress-bar" style="height:10px;border-radius:10px;"><div class="progress-fill" id="fillMetaMes" style="width:0%;background:linear-gradient(90deg,var(--accent),var(--accent2));border-radius:10px;"></div></div>
      <div style="display:flex;justify-content:space-between;margin-top:8px;">
        <span style="font-size:11px;color:var(--text3)" id="resumoMetaPct">0% concluído</span>
        <span style="font-size:11px;color:var(--text3)" id="resumoMetaFalta"></span>
      </div>
    </div>
    <div class="list-wrap">
      <div class="panel-header"><span class="panel-title">Por Plataforma</span></div>
      <div style="padding:18px;display:flex;flex-direction:column;gap:14px;" id="resumoPlatforms"></div>
    </div>
  </div>

  <!-- ═══════════════ VIEW: ANUAL ═══════════════ -->
  <div id="view-anual" class="view">
    <div class="anual-hero">
      <div class="anual-hero-card total"><div class="anual-hero-label">Total do Ano</div><div class="anual-hero-value" id="anualTotalVal">R$ 0,00</div><div class="anual-hero-sub" id="anualTotalSub"></div></div>
      <div class="anual-hero-card promos"><div class="anual-hero-label">Promoções no Ano</div><div class="anual-hero-value" id="anualPromoVal" style="color:var(--promo)">R$ 0,00</div><div class="anual-hero-sub" id="anualPromoSub"></div></div>
      <div class="anual-hero-card" style="border-top:2px solid var(--gorjeta)"><div class="anual-hero-label">Gorjetas no Ano</div><div class="anual-hero-value" id="anualGorjetaVal" style="color:var(--gorjeta)">R$ 0,00</div><div class="anual-hero-sub" id="anualGorjetaSub"></div></div>
      <div class="anual-hero-card best"><div class="anual-hero-label">Melhor Mês</div><div class="anual-hero-value" id="anualBestVal" style="color:var(--warning)">—</div><div class="anual-hero-sub" id="anualBestSub">—</div></div>
      <div class="anual-hero-card days"><div class="anual-hero-label">Dias Trabalhados</div><div class="anual-hero-value" id="anualDaysVal" style="color:var(--success)">0</div><div class="anual-hero-sub" id="anualDaysSub">no ano</div></div>
    </div>
    <div class="anual-chart-wrap">
      <div class="anual-chart-title">Ganhos por Mês</div>
      <div class="anual-bar-chart" id="anualBarChart"></div>
      <div class="anual-chart-legend">
        <span><span class="dot" style="background:var(--ifood)"></span>iFood</span>
        <span><span class="dot" style="background:var(--food99)"></span>99Food</span>
        <span><span class="dot" style="background:var(--uber-accent)"></span>Uber Eats</span>
        <span><span class="dot" style="background:var(--promo)"></span>Promoções</span>
        <span><span class="dot" style="background:var(--gorjeta)"></span>Gorjetas</span>
      </div>
    </div>
    <div class="anual-plat-grid">
      <div class="anual-plat-card"><div class="anual-plat-name"><span style="color:var(--ifood)">●</span> iFood</div><div class="anual-plat-val" id="anualPlatIfVal" style="color:var(--ifood)">R$ 0,00</div><div class="anual-plat-promo" id="anualPlatIfPromo"></div></div>
      <div class="anual-plat-card"><div class="anual-plat-name"><span style="color:var(--food99)">●</span> 99Food</div><div class="anual-plat-val" id="anualPlat99Val" style="color:var(--food99)">R$ 0,00</div><div class="anual-plat-promo" id="anualPlat99Promo"></div></div>
      <div class="anual-plat-card"><div class="anual-plat-name"><span style="color:var(--uber-accent)">●</span> Uber Eats</div><div class="anual-plat-val" id="anualPlatUbVal" style="color:var(--uber-accent)">R$ 0,00</div><div class="anual-plat-promo" id="anualPlatUbPromo"></div></div>
    </div>
    <div class="anual-months">
      <div class="anual-months-header">
        <div>Mês</div><div style="color:var(--ifood)">iFood</div><div style="color:var(--food99)">99Food</div>
        <div style="color:var(--uber-accent)">Uber</div><div style="color:var(--promo)">Promoções</div>
        <div style="color:var(--gorjeta)">Gorjetas</div><div>Total</div>
      </div>
      <div id="anualMonthBody"></div>
    </div>
  </div>

</div><!-- /app -->

<!-- ═══════════════ MODAL: DIA ═══════════════ -->
<div class="modal-overlay" id="modalOverlay" onclick="closeModalIfOutside(event)">
  <div class="modal" id="modal">
    <button class="modal-close" onclick="closeModal()">✕</button>
    <div class="modal-title" id="modalTitle">Registrar Ganhos</div>
    <div class="modal-date"  id="modalDate"></div>

    <!-- Live day summary -->
    <div class="modal-day-summary">
      <div class="mds-item">
        <div class="mds-label">Total do dia</div>
        <div class="mds-value accent" id="modalDayTotal">R$ 0,00</div>
      </div>
      <div class="mds-divider"></div>
      <div class="mds-item">
        <div class="mds-label">Horas trabalhadas</div>
        <div class="mds-value" id="modalDayHours">0h 0min</div>
      </div>
      <div class="mds-divider"></div>
      <div class="mds-item">
        <div class="mds-label">Meta</div>
        <div class="mds-value" id="modalDayMeta">—</div>
      </div>
    </div>

    <!-- TURNOS -->
    <div class="shifts-section">
      <div class="shifts-header">
        <span class="shifts-title">⏱ Turnos do Dia</span>
        <button class="btn-add-shift" onclick="addShiftRow()">+ Adicionar turno</button>
      </div>
      <div class="shifts-list" id="shiftsList"></div>
    </div>

    <div class="modal-actions">
      <button class="btn btn-danger"  onclick="clearDay()">🗑 Limpar</button>
      <button class="btn btn-ghost"   onclick="closeModal()">Cancelar</button>
      <button class="btn btn-primary" onclick="saveDay()">💾 Salvar</button>
    </div>
  </div>
</div>

<!-- ═══════════════ MODAL: PERFIL ═══════════════ -->
<div class="modal-overlay" id="profileOverlay" onclick="closeProfileIfOutside(event)">
  <div class="modal" style="max-width:400px">
    <button class="modal-close" onclick="closeProfile()">✕</button>
    <div class="modal-title">👤 Meu Perfil</div>
    <div class="modal-date">Suas informações pessoais</div>

    <div style="display:flex;flex-direction:column;gap:14px;margin-top:4px;">
      <div class="form-group">
        <label>Seu nome</label>
        <input type="text" id="profileNameInput" placeholder="Ex: Lucas Silva">
      </div>
      <div class="form-group">
        <label>Quando começou a fazer entregas?</label>
        <input type="date" id="profileStartedInput">
      </div>
      <div class="form-group">
        <label>Tipo de veículo</label>
        <div class="vehicle-grid">
          <div class="vehicle-opt selected" id="vMoto" onclick="selectVehicle('moto')">
            <div class="v-icon">🛵</div>
            <div class="v-label">Moto</div>
          </div>
          <div class="vehicle-opt" id="vBike" onclick="selectVehicle('bike')">
            <div class="v-icon">🚲</div>
            <div class="v-label">Bike</div>
          </div>
        </div>
      </div>
    </div>

    <div class="modal-actions" style="margin-top:20px">
      <button class="btn btn-ghost"   onclick="closeProfile()">Cancelar</button>
      <button class="btn btn-primary" onclick="saveProfile()">💾 Salvar perfil</button>
    </div>
  </div>
</div>

<script src="app.js"></script>
</body>
</html>
