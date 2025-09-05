  <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            margin: 0;
            padding: 0;
            background: #f0f8ff;
        }

        nav {
            background-color: #002d72;
            padding: 15px 30px;
            display: flex;
            align-items: center;
        }

        nav ul {
            list-style: none;
            display: flex;
            margin: 0;
            padding: 0;
        }

        nav ul li {
            margin-right: 25px;
        }

        nav ul li a {
            color: white;
            text-decoration: none;
            font-weight: bold;
            display: flex;
            align-items: center;
        }

        nav ul li a i {
            margin-right: 8px;
        }

        nav ul li a:hover {
            color: #ffd700;
        }

        .menu-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            padding: 40px 20px;
            gap: 30px;
        }

        .menu-item {
            background-color: #ffffff;
            border-radius: 12px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            width: 300px;
            overflow: hidden;
            text-align: center;
        }

        .menu-item img {
            width: 100%;
            height: 180px;
            object-fit: cover;
        }

        .menu-item h3 {
            color: #002d72;
            padding: 10px;
        }

        .menu-item p {
            color: #555;
            margin: 0 15px 10px 15px;
        }

        .menu-item button {
            margin: 10px;
            padding: 10px 20px;
            font-size: 16px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            transition: 0.3s;
        }

        .add-cart {
            background-color: #28a745;
            color: white;
        }

        .add-cart:hover {
            background-color: #218838;
        }

        .buy-now {
            background-color: #ffc107;
            color: black;
        }

        .buy-now:hover {
            background-color: #e0a800;
        }

        footer {
            text-align: center;
            padding: 20px;
            background: #002d72;
            color: white;
            margin-top: 50px;
        }
    </style>