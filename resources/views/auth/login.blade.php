@extends('layouts.app')

@section('title', 'Login Administrator')

@section('content')

<style>
    .login-wrapper {
        min-height: 75vh;
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 35px 0;
    }

    .login-panel {
        width: 100%;
        max-width: 950px;
        display: grid;
        grid-template-columns: 1fr 1fr;
        background: white;
        border-radius: 28px;
        overflow: hidden;
        box-shadow: 0 20px 55px rgba(23, 61, 91, .13);
    }

    .login-decoration {
        background: linear-gradient(145deg, #5799C4, #A2CFEA);
        color: white;
        padding: 55px 40px;
        display: flex;
        flex-direction: column;
        justify-content: center;
        position: relative;
        overflow: hidden;
    }

    .login-decoration::before,
    .login-decoration::after {
        content: "";
        position: absolute;
        border-radius: 50%;
        background: rgba(255,255,255,.13);
    }

    .login-decoration::before {
        width: 260px;
        height: 260px;
        top: -100px;
        right: -80px;
    }

    .login-decoration::after {
        width: 190px;
        height: 190px;
        bottom: -90px;
        left: -60px;
    }

    .login-decoration h2 {
        font-weight: 800;
        font-size: 34px;
        position: relative;
        z-index: 1;
    }

    .login-illustration {
        font-size: 100px;
        margin: 25px 0;
        position: relative;
        z-index: 1;
        animation: float 4s ease-in-out infinite;
    }

    .login-form {
        padding: 55px 45px;
    }

    .login-form h3 {
        color: #173D5B;
        font-weight: 800;
    }

    .login-form .form-control {
        padding: 13px 15px;
        border: 1px solid #D5E6F1;
        border-radius: 11px;
    }

    .login-form .form-control:focus {
        border-color: #5799C4;
        box-shadow: 0 0 0 3px rgba(87,153,196,.15);
    }

    .submit-login {
        width: 100%;
        padding: 13px;
        border: none;
        border-radius: 11px;
        background: #173D5B;
        color: white;
        font-weight: 700;
        transition: .3s;
    }

    .submit-login:hover {
        background: #28658E;
        transform: translateY(-3px);
        box-shadow: 0 8px 18px rgba(23,61,91,.2);
    }

    @media(max-width: 700px) {
        .login-panel {
            grid-template-columns: 1fr;
        }

        .login-decoration {
            padding: 35px;
        }

        .login-illustration {
            font-size: 65px;
            margin: 10px 0;
        }

        .login-form {
            padding: 35px 25px;
        }
    }
</style>

<div class="login-wrapper">
    <div class="login-panel">

        <div class="login-decoration">
            <span class="badge bg-light text-primary rounded-pill px-3 py-2 align-self-start">
                LAB EQUIPMENT
            </span>

            <div class="login-illustration">🔬</div>

            <h2>Welcome Back!</h2>

            <p class="mt-3">
                Masuk ke halaman administrator untuk mengelola
                data peralatan laboratorium dengan mudah.
            </p>
        </div>

        <div class="login-form">
            <div class="mb-4">
                <span class="section-label">ADMIN ACCESS</span>
                <h3 class="mt-2">Login Admin</h3>
                <p class="text-muted">Silakan masukkan akun administrator.</p>
            </div>

            @if ($errors->any())
                <div class="alert alert-danger">
                    {{ $errors->first() }}
                </div>
            @endif

            <form action="{{ route('login.process') }}" method="POST">
                @csrf

                <div class="mb-4">
                    <label class="form-label fw-semibold">Username</label>
                    <input
                        type="text"
                        name="username"
                        class="form-control"
                        placeholder="Masukkan username"
                        value="{{ old('username') }}"
                        required
                    >
                </div>

                <div class="mb-4">
                    <label class="form-label fw-semibold">Password</label>
                    <input
                        type="password"
                        name="password"
                        class="form-control"
                        placeholder="Masukkan password"
                        required
                    >
                </div>

                <button type="submit" class="submit-login">
                    Masuk ke Dashboard →
                </button>

                <div class="text-center mt-4">
                    <a href="/" class="text-decoration-none text-muted">
                        ← Kembali ke halaman utama
                    </a>
                </div>
            </form>
        </div>

    </div>
</div>

@endsection
