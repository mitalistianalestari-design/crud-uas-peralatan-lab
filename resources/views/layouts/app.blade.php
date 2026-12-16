<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>@yield('title', 'Sistem Informasi Peralatan Lab')</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        .login-btn {
    background: #173D5B;
    color: white;
    border: 1px solid #173D5B;
    border-radius: 8px;
    font-weight: 600;
}

.login-btn:hover {
    background: #28658E;
    color: white;
    border-color: #28658E;
}
        :root {
            --blue: #83B9DC;
            --blue-dark: #28658E;
            --blue-light: #EAF5FC;
            --navy: #173D5B;
            --white: #FFFFFF;
        }

    body {
    background:
        radial-gradient(ellipse at 10% 10%, #B9DDF2 0%, transparent 40%),
        radial-gradient(ellipse at 90% 80%, #B5D9EF 0%, transparent 45%),
        linear-gradient(135deg, #D5EBF9, #BFDFF2, #E1F1FA);
    background-attachment: fixed;
    color: var(--navy);
    overflow-x: hidden;
     }

        .navbar {
            background: var(--white);
            box-shadow: 0 4px 20px rgba(23, 61, 91, 0.08);
            animation: slideDown 0.8s ease both;
        }

        .navbar-brand {
            color: var(--navy) !important;
            font-weight: 800;
        }

        main {
            min-height: 80vh;
        }

        .btn {
            transition: all 0.3s ease;
        }

        .btn:hover {
            transform: translateY(-4px);
            box-shadow: 0 8px 18px rgba(40, 101, 142, 0.2);
        }

        .card {
            border: none;
            border-radius: 18px;
            overflow: hidden;
            transition: transform 0.4s ease, box-shadow 0.4s ease;
        }

        .card:hover {
            transform: translateY(-9px);
            box-shadow: 0 15px 30px rgba(23, 61, 91, 0.13);
        }

        .reveal {
            opacity: 0;
            transform: translateY(35px);
            transition: opacity 0.8s ease, transform 0.8s ease;
        }

        .reveal.show {
            opacity: 1;
            transform: translateY(0);
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-35px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @media (prefers-reduced-motion: reduce) {
            *, *::before, *::after {
                animation-duration: 0.01ms !important;
                transition-duration: 0.01ms !important;
            }
        }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg sticky-top">
        <div class="container">
            <a class="navbar-brand" href="/">LAB EQUIPMENT</a>

            <div class="ms-auto">
                @auth
                    <a href="{{ route('admin.dashboard') }}" class="btn btn-primary btn-sm">Dashboard</a>
                    <form action="{{ route('logout') }}" method="POST" class="d-inline">
                        @csrf
                        <button type="submit" class="btn btn-outline-primary btn-sm">Logout</button>
                    </form>
                @else
                    <a href="{{ route('login') }}" class="btn login-btn btn-sm">Login Admin</a>
                @endauth
            </div>
        </div>
    </nav>

    <main class="container py-4">
        @yield('content')
    </main>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

    <script>
        document.addEventListener('DOMContentLoaded', function () {
            const elements = document.querySelectorAll(
                'main h1, main h2, main h3, main p, main .card, main .row > div, main .table-responsive, main form'
            );

            elements.forEach((element, index) => {
                element.classList.add('reveal');
                element.style.transitionDelay = (index % 5) * 100 + 'ms';
            });

            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        entry.target.classList.add('show');
                        observer.unobserve(entry.target);
                    }
                });
            }, {
                threshold: 0.12
            });

            document.querySelectorAll('.reveal').forEach(element => {
                observer.observe(element);
            });
        });
    </script>

</body>
</html>
