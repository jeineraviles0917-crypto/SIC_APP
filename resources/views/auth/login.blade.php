<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>SIC - Portal de Talento Humano</title>
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <style>
    :root {
      --primary-green: #097954;
      --primary-green-hover: #076344;
      --dark-slate: #132238;
      --text-main: #1e293b;
      --text-muted: #64748b;
      --border-color: #cbd5e1;
      --bg-white: #ffffff;
    }

    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
      font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
    }

    body {
      min-height: 100vh;
      background-color: var(--bg-white);
      color: var(--text-main);
    }

    .split-container {
      display: grid;
      grid-template-columns: 1fr 1.15fr;
      min-height: 100vh;
    }

    /* --- COLUMNA IZQUIERDA (FORMULARIO) --- */
    .form-section {
      display: flex;
      flex-direction: column;
      justify-content: space-between;
      padding: 36px 48px;
      background-color: var(--bg-white);
    }

    .form-wrapper {
      width: 100%;
      max-width: 400px;
      margin: auto;
    }

    .brand-header {
      display: flex;
      align-items: center;
      gap: 12px;
      margin-bottom: 28px;
    }

    .brand-logo-img {
      width: 52px;
      height: 52px;
      object-fit: contain;
      border-radius: 12px;
    }

    .brand-text {
      display: flex;
      flex-direction: column;
    }

    .brand-acronym {
      font-size: 32px;
      font-weight: 800;
      line-height: 0.95;
      color: var(--dark-slate);
      letter-spacing: -0.03em;
    }

    .brand-name {
      font-size: 10.5px;
      font-weight: 500;
      line-height: 1.25;
      color: #334155;
      margin-top: 3px;
    }

    /* Pestañas de modo (Iniciar sesión / Registrarse) */
    .auth-tabs {
      display: flex;
      background: #f1f5f9;
      border-radius: 10px;
      padding: 4px;
      margin-bottom: 22px;
    }

    .auth-tab {
      flex: 1;
      text-align: center;
      padding: 8px;
      font-size: 13.5px;
      font-weight: 600;
      color: var(--text-muted);
      border-radius: 8px;
      cursor: pointer;
      border: none;
      background: transparent;
      transition: all 0.2s;
    }

    .auth-tab.active {
      background: #ffffff;
      color: var(--dark-slate);
      box-shadow: 0 1px 3px rgba(0,0,0,0.1);
    }

    .welcome-title {
      font-size: 22px;
      font-weight: 700;
      color: var(--dark-slate);
      margin-bottom: 6px;
      letter-spacing: -0.02em;
    }

    .welcome-subtitle {
      font-size: 13.5px;
      color: var(--text-muted);
      margin-bottom: 22px;
    }

    .alert-error {
      background-color: #fef2f2;
      border: 1px solid #fecaca;
      color: #b91c1c;
      font-size: 13px;
      padding: 10px 14px;
      border-radius: 10px;
      margin-bottom: 18px;
    }

    .form-group {
      margin-bottom: 16px;
    }

    .form-label {
      display: block;
      font-size: 13px;
      font-weight: 600;
      color: var(--text-main);
      margin-bottom: 6px;
    }

    .input-wrapper {
      position: relative;
      display: flex;
      align-items: center;
    }

    .input-icon {
      position: absolute;
      left: 14px;
      color: var(--text-muted);
      display: flex;
      align-items: center;
      pointer-events: none;
    }

    .form-input {
      width: 100%;
      height: 42px;
      padding: 0 42px 0 40px;
      font-size: 14px;
      color: var(--text-main);
      background-color: #ffffff;
      border: 1px solid var(--border-color);
      border-radius: 10px;
      outline: none;
      transition: border-color 0.2s, box-shadow 0.2s;
    }

    .form-input::placeholder {
      color: #94a3b8;
    }

    .form-input:focus {
      border-color: var(--primary-green);
      box-shadow: 0 0 0 3px rgba(9, 121, 84, 0.12);
    }

    .toggle-password {
      position: absolute;
      right: 12px;
      background: none;
      border: none;
      color: var(--text-muted);
      cursor: pointer;
      display: flex;
      align-items: center;
      padding: 4px;
      border-radius: 6px;
    }

    .toggle-password:hover {
      color: var(--text-main);
      background-color: #f1f5f9;
    }

    .form-options {
      display: flex;
      align-items: center;
      justify-content: space-between;
      font-size: 13px;
      margin-bottom: 20px;
    }

    .remember-me {
      display: flex;
      align-items: center;
      gap: 8px;
      color: var(--text-main);
      cursor: pointer;
      user-select: none;
    }

    .remember-me input[type="checkbox"] {
      width: 16px;
      height: 16px;
      accent-color: var(--primary-green);
      border-radius: 4px;
      cursor: pointer;
    }

    .forgot-link {
      color: var(--primary-green);
      font-weight: 500;
      text-decoration: none;
    }

    .forgot-link:hover {
      text-decoration: underline;
    }

    .btn-primary {
      width: 100%;
      height: 42px;
      background-color: var(--primary-green);
      color: #ffffff;
      font-size: 14px;
      font-weight: 600;
      border: none;
      border-radius: 10px;
      cursor: pointer;
      transition: background-color 0.2s, transform 0.1s;
    }

    .btn-primary:hover {
      background-color: var(--primary-green-hover);
    }

    .btn-primary:active {
      transform: scale(0.99);
    }

    .divider {
      display: flex;
      align-items: center;
      text-align: center;
      margin: 20px 0 16px;
      color: var(--text-muted);
      font-size: 12.5px;
    }

    .divider::before,
    .divider::after {
      content: '';
      flex: 1;
      border-bottom: 1px solid #e2e8f0;
    }

    .divider span {
      padding: 0 12px;
    }

    .sso-buttons {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 12px;
    }

    .btn-sso {
      height: 40px;
      background-color: #ffffff;
      border: 1px solid var(--border-color);
      border-radius: 10px;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
      font-size: 13px;
      font-weight: 600;
      color: var(--text-main);
      cursor: pointer;
      text-decoration: none;
      transition: background-color 0.2s, border-color 0.2s;
    }

    .btn-sso:hover {
      background-color: #f8fafc;
      border-color: #94a3b8;
    }

    .left-footer {
      width: 100%;
      max-width: 400px;
      margin: 20px auto 0;
      display: flex;
      align-items: center;
      justify-content: space-between;
      font-size: 12px;
      color: var(--text-muted);
    }

    .footer-links {
      display: flex;
      gap: 14px;
    }

    .footer-links a {
      color: var(--text-muted);
      text-decoration: none;
    }

    .footer-links a:hover {
      color: var(--primary-green);
    }

    /* --- COLUMNA DERECHA (FOTOGRAFÍA Y TARJETA FLOTANTE) --- */
    .visual-section {
      position: relative;
      background-color: #d8f3e8;
      background-image: url("{{ asset('images/login-equipo.png') }}");
      background-size: cover;
      background-position: center;
      display: flex;
      align-items: flex-end;
      padding: 40px;
      overflow: hidden;
    }

    .visual-section::after {
      content: '';
      position: absolute;
      inset: 0;
      background: linear-gradient(180deg, rgba(19, 34, 56, 0.05) 40%, rgba(19, 34, 56, 0.45) 100%);
      pointer-events: none;
    }

    .floating-metric-card {
      position: relative;
      z-index: 2;
      background: rgba(255, 255, 255, 0.9);
      backdrop-filter: blur(14px);
      -webkit-backdrop-filter: blur(14px);
      border: 1px solid rgba(255, 255, 255, 0.65);
      border-radius: 16px;
      padding: 20px 24px;
      max-width: 350px;
      box-shadow: 0 20px 40px rgba(0, 0, 0, 0.15);
    }

    .metric-header {
      display: flex;
      align-items: center;
      justify-content: space-between;
      margin-bottom: 12px;
    }

    .metric-title {
      font-size: 14px;
      font-weight: 700;
      color: var(--dark-slate);
    }

    .metric-badge {
      background-color: #d1fae5;
      color: #065f46;
      font-size: 12.5px;
      font-weight: 700;
      padding: 3px 10px;
      border-radius: 20px;
    }

    .metric-body {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 16px;
      margin-bottom: 10px;
    }

    .avatar-group {
      display: flex;
      align-items: center;
    }

    .avatar-circle {
      width: 32px;
      height: 32px;
      border-radius: 50%;
      border: 2px solid #ffffff;
      background-color: #0f766e;
      color: #ffffff;
      font-size: 11px;
      font-weight: 700;
      display: flex;
      align-items: center;
      justify-content: center;
      margin-left: -8px;
    }

    .avatar-circle:first-child {
      margin-left: 0;
      background-color: #132238;
    }

    .avatar-circle:nth-child(2) {
      background-color: #097954;
    }

    .avatar-circle:nth-child(3) {
      background-color: #10b981;
    }

    .metric-caption {
      font-size: 12px;
      line-height: 1.45;
      color: #334155;
    }

    @media (max-width: 900px) {
      .split-container {
        grid-template-columns: 1fr;
      }

      .visual-section {
        display: none;
      }

      .form-section {
        padding: 36px 24px;
      }
    }
  </style>
</head>
<body>

  <div class="split-container">
    <!-- COLUMNA IZQUIERDA: FORMULARIO -->
    <section class="form-section">
      <div class="form-wrapper">
        <!-- Logotipo SIC -->
        <div class="brand-header">
          <img src="{{ asset('img/logo.jpg') }}" alt="Logo SIC" class="brand-logo-img">
          <div class="brand-text">
            <span class="brand-acronym">SIC</span>
            <span class="brand-name">Software de Interacción y Comunicación</span>
          </div>
        </div>

        @if ($errors->any())
            <div class="alert-error">
                {{ $errors->first() }}
            </div>
        @endif

        <!-- FORMULARIO DE INICIO DE SESIÓN -->
        <div id="formLoginContainer">
          <h1 class="welcome-title">Bienvenido de nuevo</h1>
          <p class="welcome-subtitle">Inicia sesión para gestionar tu equipo</p>

          <form method="POST" action="{{ route('login.enviar') }}">
            @csrf

            <div class="form-group">
              <label class="form-label" for="correo_electronico">Correo corporativo</label>
              <div class="input-wrapper">
                <span class="input-icon">
                  <i class="fa-regular fa-envelope"></i>
                </span>
                <input type="email" id="correo_electronico" name="correo_electronico" value="{{ old('correo_electronico') }}" class="form-input" placeholder="nombre@empresa.com" required />
              </div>
            </div>

            <div class="form-group">
              <label class="form-label" for="contrasena">Contraseña</label>
              <div class="input-wrapper">
                <span class="input-icon">
                  <i class="fa-solid fa-lock"></i>
                </span>
                <input type="password" id="contrasena" name="contrasena" class="form-input" placeholder="••••••••" required />
                <button type="button" class="toggle-password" id="togglePassword" aria-label="Mostrar contraseña">
                  <i class="fa-regular fa-eye" id="eyeIcon"></i>
                </button>
              </div>
            </div>

            <div class="form-options">
              <span class="forgot-link">¿Olvidaste tu contraseña? Contacta al Administrador.</span>
            </div>

            <button type="submit" class="btn-primary">Ingresar</button>
          </form>

          </div>

      </div>

      <!-- Pie de página izquierdo -->
      <footer class="left-footer">
        <span>© {{ date('Y') }} Arista Colombia</span>
        <div class="footer-links">
          <a href="#">Soporte técnico</a>
          <a href="#">Privacidad</a>
        </div>
      </footer>
    </section>

    <!-- COLUMNA DERECHA: FOTOGRAFÍA Y TARJETA FLOTANTE -->
    <section class="visual-section">
      <div class="floating-metric-card">
        <div class="metric-header">
          <span class="metric-title">Gestión Talento Humano</span>
          <span class="metric-badge">Activo</span>
        </div>
        <div class="metric-body">
          <div class="avatar-group">
            <div class="avatar-circle">SC</div>
            <div class="avatar-circle">TH</div>
            <div class="avatar-circle">AI</div>
          </div>
          <div class="metric-caption">
            Plataforma integral para aspirantes, vacantes, ingresos y novedades.
          </div>
        </div>
      </div>
    </section>
  </div>

  <script>
    const togglePassword = document.getElementById('togglePassword');
    const passwordInput = document.getElementById('contrasena');
    const eyeIcon = document.getElementById('eyeIcon');

    if (togglePassword) {
      togglePassword.addEventListener('click', function () {
        const type = passwordInput.getAttribute('type') === 'password' ? 'text' : 'password';
        passwordInput.setAttribute('type', type);
        eyeIcon.classList.toggle('fa-eye');
        eyeIcon.classList.toggle('fa-eye-slash');
      });
    }
  </script>
</body>
</html>
