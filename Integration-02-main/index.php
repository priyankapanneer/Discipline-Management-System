<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>KR CONNECT - Smart College ERP</title>
    <link rel="icon" type="image/png" sizes="32x32" href="image/icons/mkce_s.png">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link rel="stylesheet" href="style.css?v=<?php echo @filemtime(__DIR__ . '/style.css'); ?>">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/js/bootstrap.bundle.min.js"></script>

    <style>
        :root {
            --sidebar-width: 250px;
            --sidebar-collapsed-width: 70px;
            --topbar-height: 60px;
            --footer-height: 60px;
            --primary-color: #4e73df;
            --secondary-color: #858796;
            --success-color: #1cc88a;
            --dark-bg: #1a1c23;
            --light-bg: #f8f9fc;
            --card-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            --transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        /* Content Area Styles */
        .content {
            margin-left: var(--sidebar-width);
            padding-top: var(--topbar-height);
            transition: all 0.3s ease;
            min-height: 100vh;
        }

        .sidebar.collapsed+.content {
            margin-left: var(--sidebar-collapsed-width);
        }

        body.sidebar-collapsed .content {
            margin-left: var(--sidebar-collapsed-width);
            transition: margin-left 0.25s ease;
        }

        body.sidebar-collapsed .topbar {
            left: var(--sidebar-collapsed-width) !important;
            transition: left 0.25s ease;
        }

        body.sidebar-collapsed .footer {
            left: var(--sidebar-collapsed-width) !important;
            transition: left 0.25s ease;
        }

        .breadcrumb-area {
            background: white;
            border-radius: 10px;
            box-shadow: var(--card-shadow);
            margin: 20px;
            padding: 15px 20px;
        }

        .breadcrumb-item a {
            color: var(--primary-color);
            text-decoration: none;
            transition: var(--transition);
        }

        .breadcrumb-item a:hover {
            color: #224abe;
        }

        /* Welcome banner */
        .welcome-banner {
            background: linear-gradient(45deg, #4e73df, #1cc88a);
            border-radius: 15px;
            color: white;
            padding: 30px;
            box-shadow: 0 8px 32px rgba(31, 38, 135, 0.15);
            position: relative;
            overflow: hidden;
        }

        .welcome-banner::after {
            content: "";
            position: absolute;
            bottom: -120px;
            right: -80px;
            width: 260px;
            height: 260px;
            background: rgba(255, 255, 255, 0.08);
            border-radius: 50%;
            pointer-events: none;
        }

        .welcome-banner .college-mark {
            max-height: 70px;
            width: auto;
            background: rgba(255, 255, 255, 0.9);
            border-radius: 12px;
            padding: 8px 12px;
        }

        /* Module entry tile - reuses .dashboard-cards look from style.css */
        .entry-tile {
            display: block;
            text-decoration: none;
            color: inherit;
        }

        .entry-tile .card-body {
            position: relative;
            z-index: 1;
        }

        .entry-icon {
            width: 70px;
            height: 70px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.18);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 30px;
            color: white;
            margin-bottom: 15px;
        }

        .entry-tile .enter-hint {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: rgba(255, 255, 255, 0.18);
            border-radius: 20px;
            padding: 8px 18px;
            color: white;
            font-weight: 600;
            transition: var(--transition);
        }

        .entry-tile:hover .enter-hint {
            background: rgba(255, 255, 255, 0.32);
            gap: 14px;
        }

        @media (max-width: 768px) {
            .content {
                margin-left: 0 !important;
            }

            .welcome-banner {
                padding: 20px;
            }
        }
    </style>
</head>

<body>
    <!-- Sidebar -->
    <?php include 'sidebar.php'; ?>

    <!-- Main Content -->
    <div class="content">

        <!-- Topbar -->
        <?php include 'topbar.php'; ?>

        <!-- Breadcrumb -->
        <div class="breadcrumb-area custom-gradient">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item"><a href="index.php">Home</a></li>
                    <li class="breadcrumb-item active" aria-current="page">Dashboard</li>
                </ol>
            </nav>
        </div>

        <!-- Content Area -->
        <div class="container-fluid" style="padding: 0 20px 30px 20px;">

            <div class="welcome-banner mb-4">
                <div class="d-flex align-items-center justify-content-between flex-wrap gap-3">
                    <div>
                        <h2 class="fw-bold mb-1">Student Discipline Management System</h2>
                        <p class="mb-0" style="opacity: 0.9;">
                            M. Kumarasamy College of Engineering &mdash; Campus Discipline Hub
                        </p>
                    </div>
                    <img class="college-mark" src="image/mkce.png" alt="College Logo">
                </div>
            </div>

            <div class="row g-4 justify-content-center">
                <div class="col-lg-6 col-md-8">
                    <a href="DC_module.php" class="entry-tile">
                        <div class="card shadow-sm p-3 h-100 dashboard-cards"
                            style="background: linear-gradient(135deg, #ff9e00, #ff7b00);">
                            <div class="card-body text-center text-white">
                                <div class="entry-icon mx-auto">
                                    <i class="fa-solid fa-gavel"></i>
                                </div>
                                <h4 class="fw-bold mb-2">Enter Discipline Management</h4>
                                <p class="mb-4" style="opacity: 0.9;">
                                    Record incidents, track enquiries and suspensions, and generate
                                    discipline reports.
                                </p>
                                <span class="enter-hint">
                                    Open Module <i class="fa-solid fa-arrow-right"></i>
                                </span>
                            </div>
                        </div>
                    </a>
                </div>
            </div>

        </div>

        <?php include 'footer.php'; ?>
    </div>

    <script>
        // Toggle Sidebar (safe, guarded) - attached centrally here, matching module pages
        (function () {
            const hamburger = document.getElementById('hamburger');
            const sidebar = document.getElementById('sidebar');
            const body = document.body;
            const mobileOverlay = document.getElementById('mobileOverlay');

            function isMobile() {
                return window.innerWidth <= 768;
            }

            function toggleSidebar() {
                if (!sidebar) return;

                if (isMobile()) {
                    sidebar.classList.toggle('mobile-show');
                    if (mobileOverlay) mobileOverlay.classList.toggle('show');
                    body.classList.toggle('sidebar-open');
                    body.classList.remove('sidebar-collapsed');
                } else {
                    sidebar.classList.toggle('collapsed');
                    body.classList.toggle('sidebar-collapsed');
                }
            }

            if (hamburger) hamburger.addEventListener('click', toggleSidebar);

            // Toggle User Menu (guarded)
            const userMenu = document.getElementById('userMenu');
            if (userMenu) {
                const dropdownMenu = userMenu.querySelector('.dropdown-menu');
                userMenu.addEventListener('click', (e) => {
                    e.stopPropagation();
                    if (dropdownMenu) dropdownMenu.classList.toggle('show');
                });

                document.addEventListener('click', () => {
                    if (dropdownMenu) dropdownMenu.classList.remove('show');
                });
            }
        })();
    </script>
</body>

</html>
